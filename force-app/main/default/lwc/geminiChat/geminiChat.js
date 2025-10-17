import { LightningElement } from 'lwc';
import sendPromptToGemini from '@salesforce/apex/GeminiService.sendPrompt';

export default class GeminiChat extends LightningElement {
  prompt = '';
  responseText = '';
  error = '';
  isLoading = false;

  // Button label changes while loading
  get buttonLabel() {
    return this.isLoading ? 'Sending...' : 'Send to Gemini';
  }

  // Disable the button when loading or no input
  get isButtonDisabled() {
    return this.isLoading || !this.prompt;
  }

  // Capture textarea input
  handlePromptChange(event) {
    this.prompt = event.target.value;
  }

  // Clear all values
  clear() {
    this.prompt = '';
    this.responseText = '';
    this.error = '';
  }

  // Send prompt to Apex
  async sendPrompt() {
    this.responseText = '';
    this.error = '';

    if (!this.prompt || this.isLoading) return;
    this.isLoading = true;

    try {
      const result = await sendPromptToGemini({ prompt: this.prompt });
      let parsed;

      // Try to parse JSON safely
      try {
        parsed = typeof result === 'string' ? JSON.parse(result) : result;
      } catch {
        parsed = result;
      }

      // Display AI response based on keys
      if (parsed && typeof parsed === 'object') {
        this.responseText =
          parsed.reply ||
          parsed.output ||
          parsed.text ||
          (parsed.choices && parsed.choices[0] && parsed.choices[0].text) ||
          JSON.stringify(parsed, null, 2);
      } else {
        this.responseText = String(parsed);
      }
    } catch (err) {
      this.error =
        (err && err.body && err.body.message) ||
        err.message ||
        JSON.stringify(err);
    } finally {
      this.isLoading = false;
    }
  }
}