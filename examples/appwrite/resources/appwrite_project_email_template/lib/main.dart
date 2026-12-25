import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_project_email_template/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectEmailTemplateStack extends pulumi.Stack {
  AppwriteProjectEmailTemplateStack() {
    final verification = appwrite.ProjectEmailTemplate(
      'verification',
      args: appwrite.ProjectEmailTemplateArgs(
        type: "verification".output(),
        locale: "en".output(),
        subject: "Verify your {{project}} account".output(),
        message: "<p>Hello {{user}},</p>\n<p>Follow <a href=\"{{redirect}}\">this link</a> to verify your email address.</p>\n<p>The {{project}} team</p>\n"
            .output(),
      ),
    );

    final verificationPtBr = appwrite.ProjectEmailTemplate(
      'verification_pt_br',
      args: appwrite.ProjectEmailTemplateArgs(
        type: "verification".output(),
        locale: "pt-br".output(),
        subject: "Confirme sua conta {{project}}".output(),
        message: "<p>Olá {{user}}, confirme seu e-mail: <a href=\"{{redirect}}\">{{redirect}}</a></p>"
            .output(),
        senderName: "Equipe Example".output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'verificationId': verification.projectId,
      'verificationPtBrId': verificationPtBr.projectId,
    });
  }
}
