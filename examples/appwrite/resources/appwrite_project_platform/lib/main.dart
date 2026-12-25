import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_project_platform/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectPlatformStack extends pulumi.Stack {
  AppwriteProjectPlatformStack() {
    final web = appwrite.ProjectPlatform(
      'web',
      args: appwrite.ProjectPlatformArgs(
        type: "web".output(),
        name: "Web app".output(),
        hostname: "app.example.com".output(),
      ),
    );

    final previews = appwrite.ProjectPlatform(
      'previews',
      args: appwrite.ProjectPlatformArgs(
        type: "web".output(),
        name: "Preview deployments".output(),
        hostname: "*.preview.example.com".output(),
      ),
    );

    final android = appwrite.ProjectPlatform(
      'android',
      args: appwrite.ProjectPlatformArgs(
        type: "android".output(),
        name: "Android app".output(),
        applicationId: "com.example.app".output(),
      ),
    );

    final ios = appwrite.ProjectPlatform(
      'ios',
      args: appwrite.ProjectPlatformArgs(
        type: "apple".output(),
        name: "iOS app".output(),
        bundleIdentifier: "com.example.app".output(),
      ),
    );

    final linux = appwrite.ProjectPlatform(
      'linux',
      args: appwrite.ProjectPlatformArgs(
        type: "linux".output(),
        name: "Linux app".output(),
        packageName: "example-app".output(),
      ),
    );

    final windows = appwrite.ProjectPlatform(
      'windows',
      args: appwrite.ProjectPlatformArgs(
        type: "windows".output(),
        name: "Windows app".output(),
        packageIdentifierName: "Example.App".output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'webId': web.projectPlatformId,
      'previewsId': previews.projectPlatformId,
      'androidId': android.projectPlatformId,
      'iosId': ios.projectPlatformId,
      'linuxId': linux.projectPlatformId,
      'windowsId': windows.projectPlatformId,
    });
  }
}
