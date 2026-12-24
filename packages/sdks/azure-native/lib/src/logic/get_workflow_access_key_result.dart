// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkflowAccessKey.
class const GetWorkflowAccessKeyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the resource id.
  final String? id,

  /// Gets the workflow access key name.
  final String? name,

  /// Gets or sets the not-after time.
  final String? notAfter,

  /// Gets or sets the not-before time.
  final String? notBefore,

  /// Gets the workflow access key type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'notAfter': ?notAfter,
      'notBefore': ?notBefore,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notAfter: pulumi.decodeOptional(map['notAfter'], pulumi.decodeString),
      notBefore: pulumi.decodeOptional(map['notBefore'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
