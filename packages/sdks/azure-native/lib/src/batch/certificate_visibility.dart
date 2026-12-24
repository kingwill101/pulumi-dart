import 'package:pulumi/pulumi.dart' as pulumi;

/// The visibility of the certificate.
enum CertificateVisibility(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  startTask("StartTask"),
  task("Task"),
  remoteUser("RemoteUser");

  static CertificateVisibility fromValue(String value) => switch (value) {
    "StartTask" => .startTask,
    "Task" => .task,
    "RemoteUser" => .remoteUser,
    _ => throw ArgumentError('Unknown CertificateVisibility value: $value'),
  };
}
