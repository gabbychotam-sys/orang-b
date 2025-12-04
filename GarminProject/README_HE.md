# OrangeBright - Garmin Watch Face
## פני שעון בעברית לשעוני Garmin

### 🔧 תיקונים שבוצעו:

1. ✅ תוקן אינדקס מערך ימי השבוע (day_of_week מחזיר 1-7)
2. ✅ תוקן אינדקס מערך חודשים (month מחזיר 1-12)
3. ✅ תוקנה גישה לזמן - שימוש ב-System.getClockTime()
4. ✅ תוקנה גישה לתאריך - שימוש ב-Gregorian.info()
5. ✅ נוסף Application class תקין (OrangeBrightApp)
6. ✅ נוסף WatchFace class תקין (OrangeBrightView)
7. ✅ עודכן Entry Point ב-manifest.xml

---

## 📦 בנייה והתקנה

### שלב 1: בנה את הפרויקט

פתח Command Prompt בתיקיית הפרויקט והרץ:

```cmd
cd C:\path\to\GarminProject
monkeyc -o build\OrangeBright.prg -m manifest.xml -y developer_key.pem -d fenix8_51mm Main.mc
```

או פשוט הרץ את הקובץ:
```cmd
build-simple.bat
```

### שלב 2: בדוק שגיאות

אם הבנייה הצליחה, תראה קובץ חדש:
```
build\OrangeBright.prg
```

אם יש שגיאות, העתק את הודעת השגיאה ועדכן אותי.

### שלב 3: בדיקה בסימולטור (אופציונלי)

```cmd
connectiq
```
בחר Fenix 8 51mm ובדוק את ה-watch face.

### שלב 4: העלאה לשעון

**אופציה א': העתקה ישירה**
1. חבר את שעון Garmin למחשב דרך USB
2. פתח את כונן השעון
3. העתק את `build\OrangeBright.prg` לתיקייה `GARMIN\APPS`
4. נתק את השעון
5. בשעון: Settings → Watch Faces → בחר OrangeBright

**אופציה ב': דרך Garmin Express**
1. השתמש ב-Garmin Express להעלאת האפליקציה

---

## 🎨 מה ה-Watch Face עושה?

- **רקע כתום** - צבע בולט וברור
- **שעה גדולה** - פורמט 24 שעות
- **תאריך בעברית** - יום בשבוע, תאריך וחודש בעברית

דוגמה:
```
14:35
שלישי • 4 דצמבר
```

---

## 🔍 פרטים טכניים

- **SDK Version**: Connect IQ 4.1.2
- **Device**: Fenix 8 51mm
- **Language**: Monkey C
- **Type**: Watch Face

---

## 📝 הערות חשובות

1. הטקסט העברי עשוי להיראות שונה בהתאם לגרסת הקושחה של השעון
2. אם התאריך לא מוצג נכון, ודא ש-RTL תומך במכשיר שלך
3. המפתח developer_key.pem כבר כלול בפרויקט

---

## 🐛 תקלות נפוצות

**שגיאת קומפילציה: "Invalid syntax"**
- ודא ש-Monkey C SDK מעודכן לגרסה 4.1.2+

**התאריך לא מוצג:**
- בדוק בסימולטור תחילה
- יתכן ובעיית RTL - נסה בלי עברית

**השעון לא מזהה את הקובץ:**
- ודא שההעתקה היא לתיקייה `GARMIN\APPS`
- הפעל מחדש את השעון

---

## 💡 שאלות?

אם נתקלת בבעיות, העתק את הודעת השגיאה המלאה ועדכן אותי!
