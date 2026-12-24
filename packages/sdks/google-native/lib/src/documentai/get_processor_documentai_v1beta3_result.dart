// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1beta3_processor_version_alias_response.dart';

/// Result data returned by getProcessor.
class const GetProcessorDocumentaiV1beta3Result({
  /// The time the processor was created.
  final String? createTime,

  /// The default processor version.
  final String? defaultProcessorVersion,

  /// The display name of the processor.
  final String? displayName,

  /// The [KMS key](https://cloud.google.com/security-key-management) used for encryption and decryption in CMEK scenarios.
  final String? kmsKeyName,

  /// Immutable. The resource name of the processor. Format: `projects/{project}/locations/{location}/processors/{processor}`
  final String? name,

  /// Immutable. The http endpoint that can be called to invoke processing.
  final String? processEndpoint,

  /// The processor version aliases.
  final List<GoogleCloudDocumentaiV1beta3ProcessorVersionAliasResponse>?
  processorVersionAliases,

  /// The state of the processor.
  final String? state,

  /// The processor type, such as: `OCR_PROCESSOR`, `INVOICE_PROCESSOR`. To get a list of processor types, see FetchProcessorTypes.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'defaultProcessorVersion': ?defaultProcessorVersion,
      'displayName': ?displayName,
      'kmsKeyName': ?kmsKeyName,
      'name': ?name,
      'processEndpoint': ?processEndpoint,
      'processorVersionAliases': ?switch (processorVersionAliases) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDocumentaiV1beta3ProcessorVersionAliasResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'state': ?state,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      defaultProcessorVersion: pulumi.decodeOptional(
        map['defaultProcessorVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      kmsKeyName: pulumi.decodeOptional(map['kmsKeyName'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      processEndpoint: pulumi.decodeOptional(
        map['processEndpoint'],
        pulumi.decodeString,
      ),
      processorVersionAliases: pulumi.decodeOptional(
        map['processorVersionAliases'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1beta3ProcessorVersionAliasResponse.fromMap,
        ),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
