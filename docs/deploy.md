# Put it online

## The quick way: Netlify Drop

1. Create a free account at netlify.com and stay signed in. Without it, the link is locked with a temporary password.
2. On your laptop, open app.netlify.com/drop.
3. Drag your `app` folder onto the page. Only the `app` folder, not the whole kit.
4. Click **Make public**. A box opens with Public already picked. Scroll to the bottom of that box and click **Make public** again. Until you do, the project stays private: only you can see it, and everyone else gets a Netlify login page.
5. Open the link in a private browser window, or on your phone with Wi-Fi off, to check that anyone can see it.

The same setting lives in **Project configuration**, then **General**, then **Visitor access**, then **Project visibility**.

## Update it later

Change your app. Then open your project on netlify.com, go to **Deploys**, and drag the `app` folder onto the drop zone at the bottom of the page. It updates the same link. Dragging it onto app.netlify.com/drop again would make a second site.

## Optional: let your AI deploy for you

The Netlify connector (an MCP server) lets your AI put the app online and give you the link. You need Node.js 24 or newer from nodejs.org.

- **Google Antigravity:** open **Customizations**, find **Netlify**, select **Add**, and approve the sign-in in your browser.
- **Claude Code:** run `claude mcp add --transport http netlify https://mcp.netlify.com/mcp`, then sign in when it asks.
- **Cursor:** use the "Install MCP Server on Cursor" button on docs.netlify.com/build/build-with-ai/netlify-mcp-server
- **Any other tool:** run `npx -y add-mcp https://mcp.netlify.com/mcp` and pick your tool.

Then type: "Deploy the app folder to Netlify as a production deploy and give me the link." Click **Make public** afterwards, as above.
