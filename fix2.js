const fs = require('fs');

let content = fs.readFileSync('lib/features/home/presentation/screens/home_screen.dart', 'utf-8');

content = content.replace(/final firstName = user\?\.fullName\?\.split\(' '\)\.first \?\? '.*?';/g, "final firstName = user?.fullName?.split(' ').first ?? '÷Ì›';");

// Use flexible around firstName text
const badRow = `                                    Text(
                                      firstName,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: AppTheme.primary,
                                          ),
                                    ),`;
const goodRow = `                                    Flexible(
                                      child: Text(
                                        firstName,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: AppTheme.primary,
                                            ),
                                      ),
                                    ),`;

content = content.replace(badRow, goodRow);

fs.writeFileSync('lib/features/home/presentation/screens/home_screen.dart', content, 'utf-8');
