# 🟠 OrangeBright - Watch Face לשעון Garmin

## ✨ מה שונה בגרסה המתוקנת?

### 🐛 תיקוני באגים קריטיים:

1. ✅ **תוקנה שגיאת Layout**
   - הוסר קריאה ל-`setLayout()` שגורם ל-crash
   - כעת הכל מצויר ידנית ללא Layout

2. ✅ **תוקן רקע כתום**
   - שונה מ-`COLOR_BLACK` ל-`COLOR_ORANGE`
   - עכשיו הרקע באמת כתום!

3. ✅ **תאריך בעברית**
   - נוספו מערכי ימי שבוע וחודשים בעברית
   - תוקן אינדקס המערכים (day_of_week: 1-7, month: 1-12)
   - הטקסט מוצג בעברית: "שלישי • 4 דצמבר"

4. ✅ **שיפור תצוגה**
   - טקסט לבן על רקע כתום לנראות טובה יותר
   - מחוון שניות נוסף (עיגול קטן שמסתובב)
   - גופנים משופרים

---

## 📋 מה ה-Watch Face מציג?

```
╔════════════════════════╗
║                        ║
║                        ║
║       14:35            ║  ← שעה (גדול ולבן)
║                        ║
║  שלישי • 4 דצמבר      ║  ← תאריך בעברית
║                        ║
║         ⚪            ║  ← מחוון שניות
║                        ║
╚════════════════════════╝
   רקע כתום בהיר
```

---

## 🚀 הוראות בנייה

### Windows:

1. פתח Command Prompt בתיקיית הפרויקט
2. הרץ:
   ```cmd
   build.bat
   ```

### Linux/Mac:

1. פתח Terminal בתיקיית הפרויקט
2. הרץ:
   ```bash
   ./build.sh
   ```

### תוצאה:

אם הבנייה הצליחה, תראה:
```
build/OrangeBright.prg
```

---

## 📱 העלאה לשעון

### שיטה 1: העתקה ישירה (מומלץ)

1. **חבר את השעון למחשב** דרך USB
2. **פתח את כונן השעון** (אמור להופיע כמו USB drive)
3. **נווט לתיקייה** `GARMIN\APPS`
4. **העתק את הקובץ** `build\OrangeBright.prg` לתיקייה
5. **נתק את השעון** בבטחה
6. **הפעל מחדש** את השעון
7. **בחר Watch Face:**
   - Settings → Watch Face → בחר "OrangeBright"

### שיטה 2: דרך Garmin Express

1. פתח Garmin Express במחשב
2. חבר את השעון
3. בחר "Add Custom Watch Face"
4. בחר את `build\OrangeBright.prg`
5. סנכרן לשעון

---

## 🔍 פרטים טכניים

| מאפיין | ערך |
|--------|-----|
| **שם האפליקציה** | OrangeBright |
| **סוג** | Watch Face |
| **מכשיר נתמך** | Fenix 8 Solar 51mm |
| **SDK גרסה** | Connect IQ 3.0.0+ |
| **שפת תכנות** | Monkey C |
| **רישיון** | Personal Use |

---

## 📁 מבנה הפרויקט

```
OrangeBright_Fixed/
├── source/
│   ├── OrangeBrightApp.mc      # קובץ האפליקציה הראשי
│   └── OrangeBrightView.mc     # קובץ התצוגה (כאן כל הלוגיקה)
├── resources/
│   ├── icon.png                # אייקון ה-launcher
│   ├── resources.xml           # הגדרות משאבים
│   └── strings/
│       └── strings.xml         # מחרוזות
├── manifest.xml                # הגדרות האפליקציה
├── monkey.jungle               # קובץ תצורת בנייה
├── developer_key.pem           # מפתח מפתח
├── build.bat                   # סקריפט בנייה Windows
├── build.sh                    # סקריפט בנייה Linux/Mac
└── README.md                   # המדריך הזה
```

---

## 🐛 פתרון בעיות נפוצות

### ❌ "monkeyc: command not found"

**פתרון:**
1. התקן Connect IQ SDK מ: https://developer.garmin.com/connect-iq/sdk/
2. הוסף ל-PATH:
   - **Windows**: הוסף את תיקיית `bin` של ה-SDK ל-PATH
   - **Linux/Mac**: הוסף לקובץ `~/.bashrc` או `~/.zshrc`:
     ```bash
     export PATH=/path/to/connectiq-sdk/bin:$PATH
     ```

### ❌ "Device 'fenix8solar51mm' not found"

**פתרון:**
1. עדכן את ה-SDK לגרסה 7.4.1 או חדשה יותר
2. אם עדיין לא עובד, נסה להשתמש במכשיר תואם אחר:
   - פתח `manifest.xml`
   - שנה `fenix8solar51mm` ל-`fenix7xpro` או `fenix6xpro`

### ❌ הטקסט העברי לא מוצג נכון

**הסבר:**
- חלק מדגמי Garmin אינם תומכים ב-RTL (ימין לשמאל)
- הטקסט יוצג, אבל עלול להיות הפוך או לא מסודר

**אפשרות:**
- אם זה מפריע, אפשר לשנות לאנגלית בקובץ `OrangeBrightView.mc`

### ❌ השעון לא מזהה את הקובץ

**פתרון:**
1. ודא שהעתקת לתיקייה הנכונה: `GARMIN\APPS`
2. ודא שסיומת הקובץ היא `.prg`
3. נתק את השעון בצורה בטוחה
4. הפעל מחדש את השעון

---

## 🎨 התאמה אישית

### לשנות צבעי רקע:

ערוך את `source/OrangeBrightView.mc`, שורה 30:

```monkeyc
// במקום:
dc.setColor(Gfx.COLOR_ORANGE, Gfx.COLOR_ORANGE);

// נסה:
dc.setColor(Gfx.COLOR_BLUE, Gfx.COLOR_BLUE);    // כחול
dc.setColor(Gfx.COLOR_RED, Gfx.COLOR_RED);      // אדום
dc.setColor(Gfx.COLOR_GREEN, Gfx.COLOR_GREEN);  // ירוק
```

### להסיר את מחוון השניות:

מחק שורות 62-68 ב-`OrangeBrightView.mc`

### לשנות לאנגלית:

ערוך שורות 45-49 ב-`OrangeBrightView.mc`:

```monkeyc
var weekdays = ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"];
var months = ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"];
```

---

## 💡 עזרה נוספת

אם נתקלת בבעיות:
1. העתק את הודעת השגיאה המלאה
2. בדוק שכל הקבצים קיימים
3. ודא שה-SDK מעודכן
4. נסה לבנות בסימולטור תחילה: `connectiq`

---

## 📝 רישיון

פרויקט זה נוצר לשימוש אישי. אתה מוזמן לשנות ולהתאים אישית לפי צרכיך.

**נהנה מה-Watch Face? שתף אותו עם חברים! 🟠**
