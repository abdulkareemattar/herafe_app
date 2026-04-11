const replacements = {
  'Ø§Ø®ØªØ± Ù…Ù‡Ù†ØªÙƒ Ø§Ù„Ø£Ø³Ø§Ø³ÙŠØ©': 'ÇÎÊÑ ãåäÊß ÇáÃÓÇÓíÉ',
  'ØªØ¹Ø°Ø± ØªØÙ…ÙŠÙ„ Ø§Ù„ØØ±Ù': 'ÊÚÐÑ ÊÍãíá ÇáÍÑÝ',
  'Ø§Ù„Ù…ØªØ§Ø¨Ø¹Ø©': 'ÇáãÊÇÈÚÉ',
  'Ø¥Ø±Ø³Ø§Ù„ Ø§Ù„Ø·Ù„Ø¨': 'ÅÑÓÇá ÇáØáÈ',
  'Ø§Ø³ØªÙ…Ø§Ø±Ø© Ø§Ù„ØªÙˆØ«ÙŠÙ‚': 'ÇÓÊãÇÑÉ ÇáÊæËíÞ',
  'Ø§ÙƒØªØ¨ Ù†Ø¨Ø°Ø© Ø¹Ù†Ùƒ:': 'ÇßÊÈ äÈÐÉ Úäß:',
  'Ø§Ù„Ø®Ø¨Ø±Ø©': 'ÇáÎÈÑÉ:',
  'Ø§Ù„Ø³Ø¹Ø± Ø§Ù„Ø£Ø¯Ù†Ù‰': 'ÇáÓÚÑ ÇáÃÏäì:'
};
const fs = require('fs');
['lib/features/auth/presentation/screens/finish_craftsman_screen.dart'].forEach(file => {
  if(fs.existsSync(file)) {
    let content = fs.readFileSync(file, 'utf-8');
    for (const [bad, good] of Object.entries(replacements)) {
      content = content.split(bad).join(good);
    }
    fs.writeFileSync(file, content, 'utf-8');
  }
});
