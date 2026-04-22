const functions = require('firebase-functions');
const admin = require('firebase-admin');
admin.initializeApp();

// Triggers when a new model is added to /ai_models/{modelId}
exports.notifyNewModel = functions.database
  .ref('/ai_models/{modelId}')
  .onCreate(async (snapshot, context) => {
    const modelId = context.params.modelId;
    const model = snapshot.val();

    if (!model || !model.name) {
      console.log('Invalid model data, skipping notification');
      return null;
    }

    const message = {
      notification: {
        title: '🤖 New AI Model Added!',
        body: `${model.name} by ${model.company} is now on AI Explorer`,
      },
      data: {
        modelId: modelId,
        type: 'new_model',
        click_action: 'FLUTTER_NOTIFICATION_CLICK',
      },
      android: {
        notification: {
          channelId: 'ai_model_alerts',
          priority: 'high',
          color: '#00D4FF',
        },
      },
      topic: 'new_models',  // all subscribers receive this
    };

    try {
      const response = await admin.messaging().send(message);
      console.log(`Notification sent for model ${modelId}:`, response);
      return response;
    } catch (error) {
      console.error('Error sending notification:', error);
      return null;
    }
  });
