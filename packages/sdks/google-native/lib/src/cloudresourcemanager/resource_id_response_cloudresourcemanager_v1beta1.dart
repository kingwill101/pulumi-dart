// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A container to reference an id for any resource type. A `resource` in Google Cloud Platform is a generic term for something you (a developer) may want to interact with through one of our API's. Some examples are an App Engine app, a Compute Engine instance, a Cloud SQL database, and so on.
class const ResourceIdResponseCloudresourcemanagerV1beta1({
  /// Required field representing the resource type this id is for. At present, the valid types are "project", "folder", and "organization".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(type: pulumi.decodeInput(map['type'], pulumi.decodeString));
  }
}
