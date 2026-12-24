// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'label_descriptor_response.dart';

/// A description of a log type. Example in YAML format: - name: library.googleapis.com/activity_history description: The history of borrowing and returning library items. display_name: Activity labels: - key: /customer_id description: Identifier of a library customer
class const LogDescriptorResponse({
  /// A human-readable description of this log. This information appears in the documentation and can contain details.
  required final pulumi.Input<String> description,

  /// The human-readable name for this log. This information appears on the user interface and should be concise.
  required final pulumi.Input<String> displayName,

  /// The set of labels that are available to describe a specific log entry. Runtime requests that contain labels not specified here are considered invalid.
  required final pulumi.Input<List<LabelDescriptorResponse>> labels,

  /// The name of the log. It must be less than 512 characters long and can include the following characters: upper- and lower-case alphanumeric characters [A-Za-z0-9], and punctuation characters including slash, underscore, hyphen, period [/_-.].
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'displayName': displayName,
      'labels':
          pulumi.Input.mapInputValue<
            List<LabelDescriptorResponse>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<
                  LabelDescriptorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) =>
            pulumi.decodeObjectList(value, LabelDescriptorResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
