@echo off
echo Importing AI FAQ Chatbot database into MySQL...
echo Make sure XAMPP MySQL is running before continuing.
echo.
pause

mysql -u root -p < aifaqchatbot_complete.sql

echo.
echo Database import completed!
echo You can now run the AI FAQ Chatbot application.
pause