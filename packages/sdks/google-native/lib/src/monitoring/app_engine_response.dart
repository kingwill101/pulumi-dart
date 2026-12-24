// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// App Engine service. Learn more at https://cloud.google.com/appengine.
class const AppEngineResponse({
  /// The ID of the App Engine module underlying this service. Corresponds to the module_id resource label in the gae_app monitored resource (https://cloud.google.com/monitoring/api/resources#tag_gae_app).
  required final pulumi.Input<String> moduleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'moduleId': moduleId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      moduleId: pulumi.decodeInput(map['moduleId'], pulumi.decodeString),
    );
  }
}
