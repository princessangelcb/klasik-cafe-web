## Setup Instructions

### Requirements
- Visual Studio Code
- Live Server extension
- Web browser

### Running the Website Locally

1. Clone or download the project repository.
2. Open the project folder in Visual Studio Code.
3. Copy `.env.example` and rename the copy to `.env`.
4. Make sure the Supabase connection in `js/supabase.js` is properly configured.
5. Open `index.html`.
6. Right-click inside the file and select **Open with Live Server**.
7. The website should open in your default browser.

**Note:** The current frontend uses the Supabase configuration in `js/supabase.js`. The `.env` file is not automatically loaded by the browser.

### Local Website Address

`http://127.0.0.1:5500/index.html`