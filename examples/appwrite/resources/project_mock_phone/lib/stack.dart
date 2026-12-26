import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_project_mock_phone/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectMockPhoneStack extends pulumi.Stack {
  AppwriteProjectMockPhoneStack() {
    final appReview = appwrite.ProjectMockPhone(
      'app_review',
      args: appwrite.ProjectMockPhoneArgs(
        number: "+15555550100".output(),
        otp: "123456".output(),
      ),
    );

    registerOutputs(<String, Object?>{'appReviewId': appReview.projectId});
  }
}
