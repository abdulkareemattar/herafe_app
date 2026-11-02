// import { serve } from "https://deno.land/std@0.168.0/http/server.ts";
// import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

// // نستورد مكتبة فايربيز (Firebase Admin) المدعومة رسمياً في Supabase Edge Functions
// import admin from "npm:firebase-admin@11.11.1";

// // 1. قراءة مفتاح فايربيز السري من بيئة الاستضافة
// const serviceAccountKeyStr = Deno.env.get("FIREBASE_SERVICE_ACCOUNT_KEY");
// let serviceAccount: any = null;

// try {
//   if (serviceAccountKeyStr) {
//     serviceAccount = JSON.parse(serviceAccountKeyStr);
    
//     // تهيئة تطبيق فايربيز إذا لم يكن مهيئاً مسبقاً
//     if (!admin.apps.length) {
//       admin.initializeApp({
//         credential: admin.credential.cert(serviceAccount),
//       });
//     }
//   }
// } catch (error) {
//   console.error("خطأ في قراءة ملف فايربيز السري:", error);
// }

// serve(async (req) => {
//   try {
//     // 2. قراءة البيانات القادمة من قاعدة البيانات (متى ما أضيف سطر جديد في جدول الإشعارات)
//     const payload = await req.json();
//     const notification = payload.record;

//     // إذا لم يكن هناك معرّف مستخدم، نوقف العملية
//     if (!notification || !notification.user_id) {
//       return new Response("No user ID found in notification record", { status: 400 });
//     }

//     if (!admin.apps.length) {
//       return new Response("Firebase Admin is not initialized. Check your FIREBASE_SERVICE_ACCOUNT_KEY.", { status: 500 });
//     }

//     // 3. تهيئة اتصال بقاعدة بيانات Supabase الخاصة بك لجلب التوكن الخاص بالمستخدم
//     const supabaseUrl = Deno.env.get("SUPABASE_URL") ?? "";
//     const supabaseKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "";
//     const supabase = createClient(supabaseUrl, supabaseKey);

//     // 4. استخراج عنوان الهاتف (fcm_token) الخاص بهذا المستخدم من جدول Profiles
//     const { data: profile, error } = await supabase
//       .from("profiles")
//       .select("fcm_token")
//       .eq("id", notification.user_id)
//       .single();

//     if (error || !profile?.fcm_token) {
//       console.log(`لا يوجد توكن فايربيز للمستخدم: ${notification.user_id}. تم تخطي إرسال الإشعار.`);
//       return new Response("No FCM token found for user", { status: 200 }); // إعادة 200 كي لا يظن Webhook أنه فشل
//     }

//     // 5. تجهيز رسالة الإشعار لإرسالها عبر فايربيز
//     const message = {
//       notification: {
//         title: notification.title || "تنبيه جديد",
//         body: notification.body || "لديك إشعار جديد في التطبيق",
//       },
//       token: profile.fcm_token, // عنوان الهاتف الذي جلبناه!
//       data: {
//         notification_id: notification.id,
//         type: notification.type,
//       },
//     };

//     // 6. إرسال الإشعار! 🚀
//     const response = await admin.messaging().send(message);
//     console.log("تم إرسال الإشعار بنجاح عبر فايربيز:", response);

//     return new Response(JSON.stringify({ success: true, messageId: response }), {
//       headers: { "Content-Type": "application/json" },
//       status: 200,
//     });

//   } catch (err) {
//     console.error("حدث خطأ أثناء محاولة إرسال الإشعار:", err);
//     // return new Response(JSON.stringify({ error: err.message }), { status: 500 });
//   }
// });