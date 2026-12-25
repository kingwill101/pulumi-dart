import 'dart:io';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_messaging_provider/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMessagingProviderStack extends pulumi.Stack {
  AppwriteMessagingProviderStack() {
    final config = pulumi.Config('appwrite');

    final sendgrid = appwrite.MessagingProvider(
      'sendgrid',
      args: appwrite.MessagingProviderArgs(
        name: "sendgrid".output(),
        type: "sendgrid".output(),
        apiKey: config.require('sendgridApiKey').output(),
        fromEmail: "noreply@example.com".output(),
        fromName: "my app".output(),
      ),
    );

    final smtp = appwrite.MessagingProvider(
      'smtp',
      args: appwrite.MessagingProviderArgs(
        name: "smtp".output(),
        type: "smtp".output(),
        host: "smtp.example.com".output(),
        port: 587.output(),
        username: "user@example.com".output(),
        password: config.require('smtpPassword').output(),
        encryption: "tls".output(),
        fromEmail: "noreply@example.com".output(),
      ),
    );

    final twilio = appwrite.MessagingProvider(
      'twilio',
      args: appwrite.MessagingProviderArgs(
        name: "twilio".output(),
        type: "twilio".output(),
        accountSid: config.require('twilioAccountSid').output(),
        authToken: config.require('twilioAuthToken').output(),
        from: "+1234567890".output(),
      ),
    );

    final fcm = appwrite.MessagingProvider(
      'fcm',
      args: appwrite.MessagingProviderArgs(
        name: "fcm".output(),
        type: "fcm".output(),
        serviceAccountJson: File("firebase-service-account.json")
            .readAsStringSync()
            .output(),
      ),
    );

    final ses = appwrite.MessagingProvider(
      'ses',
      args: appwrite.MessagingProviderArgs(
        name: "ses".output(),
        type: "ses".output(),
        accessKey: config.require('awsAccessKeyId').output(),
        secretKey: config.require('awsSecretAccessKey').output(),
        region: "us-east-1".output(),
        fromEmail: "noreply@example.com".output(),
        fromName: "my app".output(),
      ),
    );

    final appwrite_ = appwrite.MessagingProvider(
      'appwrite',
      args: appwrite.MessagingProviderArgs(
        name: "appwrite push".output(),
        type: "appwrite".output(),
        qos: 1.output(),
        expiry: 86400.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'sendgridId': sendgrid.messagingProviderId,
      'smtpId': smtp.messagingProviderId,
      'twilioId': twilio.messagingProviderId,
      'fcmId': fcm.messagingProviderId,
      'sesId': ses.messagingProviderId,
      'appwrite_Id': appwrite_.messagingProviderId,
    });
  }
}
