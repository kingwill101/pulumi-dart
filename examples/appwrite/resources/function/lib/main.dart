import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_function/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteFunctionStack extends pulumi.Stack {
  AppwriteFunctionStack() {
    final helloWorld = appwrite.FunctionType(
      'hello_world',
      args: appwrite.FunctionArgs(
        name: "hello-world".output(),
        runtime: "node-22".output(),
        entrypoint: "index.js".output(),
        commands: "npm install".output(),
      ),
    );

    final scheduled = appwrite.FunctionType(
      'scheduled',
      args: appwrite.FunctionArgs(
        name: "daily-cleanup".output(),
        runtime: "node-22".output(),
        schedule: "0 0 * * *".output(),
        timeout: 60.output(),
      ),
    );

    final hourly = appwrite.FunctionType(
      'hourly',
      args: appwrite.FunctionArgs(
        name: "sync-inventory".output(),
        runtime: "node-22".output(),
        interval: 60.output(),
      ),
    );

    final eventDriven = appwrite.FunctionType(
      'event_driven',
      args: appwrite.FunctionArgs(
        name: "on-user-create".output(),
        runtime: "node-22".output(),
        events: ["users.*.create"].output(),
        entrypoint: "index.js".output(),
        executes: ["any"].output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'helloWorldId': helloWorld.projectId,
      'scheduledId': scheduled.projectId,
      'hourlyId': hourly.projectId,
      'eventDrivenId': eventDriven.projectId,
    });
  }
}
