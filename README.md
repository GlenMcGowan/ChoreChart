# 📅 ChoreChart

A state-of-the-art, premium glassmorphism household chore scheduler and monthly calendar generator. **ChoreChart** uses a deterministic mathematical rotation engine to automatically distribute chores sequentially among family members, ensuring fair distribution without manual tracking.

The application is pre-populated with your household's exact configuration (Mom, Dad, Collin, Sydney, Hayden) and chore schedules, making it ready to use out-of-the-box.

---

## ✨ Features

- **🗓️ Multi-View Calendar**: Switch seamlessly between **Month Grid**, **Spacious Week Row**, and a focused **Day (Today) Focus Dashboard**.
- **🎯 Today's Focus Dashboard**: Features an interactive daily checklist with a gorgeous, dynamic progress bar showing the percentage of completed chores for that day.
- **🌀 Deterministic Rotation Engine**: No sequential drift or synchronization issues! Chores rotate sequentially and mathematically based on the calendar date.
- **🛠️ Custom Deep Clean Cycles**: Easily configure groups of monthly chores (like the *Monthly Deep Clean Weekend*) that rotate assignees monthly.
- **✏️ Interactive Ad-Hoc Overrides**: Check off chores directly on the calendar. Need to reassign a chore for a single day? Click on their avatar and pick a temporary assignee without disrupting the overall rotation.
- **🖨️ Printer-Friendly Layout**: A dedicated print stylesheet instantly formats the calendar into a high-contrast, clean grid ready for printing or saving to PDF.
- **📅 Google/Apple Calendar Export**: Download a standard `.ics` file for the entire month's schedule to import chores directly into your personal digital calendar.
- **💾 Local Browser Storage**: Automatically saves all your custom chores, family members, completions, and overrides locally in your browser.

---

## 🚀 One-Step Installation & Run

ChoreChart is built entirely using modern Vanilla Web technologies (HTML5, CSS3, and ES6+ JavaScript Modules). It has **zero external dependencies** and does not require `npm install` or complex build steps.

### Option 1: Direct File Opening (No Server Needed)
You can run the application by simply double-clicking the **`index.html`** file in your browser!

### Option 2: Run via Local Python Server (Recommended)
Running via a local server provides a smoother experience for local storage and module loading.

#### On macOS / Linux:
1. Open your terminal in this directory.
2. Make the run script executable:
   ```bash
   chmod +x run.sh
   ```
3. Run the script:
   ```bash
   ./run.sh
   ```
4. Open your browser and navigate to: **[http://localhost:8000](http://localhost:8000)**

#### On Windows:
1. Double-click the **`run.bat`** file.
2. It will automatically open the browser to **[http://localhost:8000](http://localhost:8000)** and start the server.

---

## 🛠️ Project Structure
```text
ChoreChart/
├── index.html        # Semantic HTML5 layout, configuration modals, and overlays
├── style.css         # Premium glassmorphism styling, variables, and print overrides
├── app.js            # Core scheduling algorithms, state, and UI event coordinators
├── README.md         # Documentation and guide
├── run.sh            # One-click startup script for macOS/Linux
└── run.bat           # One-click startup script for Windows
```

---

## ⚙️ How the Scheduling Engine Works

Instead of storing and simulating state day-by-day, ChoreChart computes assignee assignments deterministically based on dates:

- **Daily Chores**:
  $$\text{Assignee Index} = (\text{startIndex} + \text{daysElapsed}) \pmod{\text{poolLength}}$$
- **Weekly Chores (Single or Multi-Day)**:
  $$\text{Assignee Index} = (\text{startIndex} + \text{occurrencesElapsed} - 1) \pmod{\text{poolLength}}$$
- **Monthly Groups (e.g. Deep Clean Weekend)**:
  $$\text{Assignee Index} = (\text{monthsElapsed} \times \text{choresCount} + \text{choreIndex}) \pmod{\text{poolLength}}$$
  *This ensures that in Month 1, Mom, Dad, and Collin do the chores. In Month 2, Sydney, Hayden, and Mom do them, rotating perfectly with 2 people off-duty.*
