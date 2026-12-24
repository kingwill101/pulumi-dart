// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEndpointAttachment.
class const GetEndpointAttachmentResult({
  /// Created time.
  final String? createTime,

  /// Optional. Description of the resource.
  final String? description,

  /// The Private Service Connect connection endpoint ip
  final String? endpointIp,

  /// Optional. Resource labels to represent user-provided metadata. Refer to cloud documentation on labels for more details. https://cloud.google.com/compute/docs/labeling-resources
  final Map<String, String>? labels,

  /// Resource name of the Endpoint Attachment. Format: projects/{project}/locations/{location}/endpointAttachments/{endpoint_attachment}
  final String? name,

  /// The path of the service attachment
  final String? serviceAttachment,

  /// Updated time.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'endpointIp': ?endpointIp,
      'labels': ?labels,
      'name': ?name,
      'serviceAttachment': ?serviceAttachment,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      endpointIp: pulumi.decodeOptional(map['endpointIp'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serviceAttachment: pulumi.decodeOptional(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
