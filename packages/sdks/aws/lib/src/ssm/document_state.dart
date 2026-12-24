// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'document_attachments_source.dart';
import 'document_parameter.dart';

/// Input properties used for looking up and filtering Document resources.
class const DocumentState({
  /// ARN of the document.
  final pulumi.Input<String?>? arn,

  /// One or more configuration blocks describing attachments sources to a version of a document. See `attachmentsSource` block below for details.
  final pulumi.Input<List<DocumentAttachmentsSource>?>? attachmentsSources,

  /// The content for the SSM document in JSON or YAML format. The content of the document must not exceed 64KB. This quota also includes the content specified for input parameters at runtime. We recommend storing the contents for your new document in an external JSON or YAML file and referencing the file in a command.
  final pulumi.Input<String?>? content,

  /// The date the document was created.
  final pulumi.Input<String?>? createdDate,

  /// The default version of the document.
  final pulumi.Input<String?>? defaultVersion,

  /// A description of what the parameter does, how to use it, the default value, and whether or not the parameter is optional.
  final pulumi.Input<String?>? description,

  /// The format of the document. Valid values: `JSON`, `TEXT`, `YAML`.
  final pulumi.Input<String?>? documentFormat,

  /// The type of the document. For a list of valid values, see the [API Reference](https://docs.aws.amazon.com/systems-manager/latest/APIReference/API_CreateDocument.html#systemsmanager-CreateDocument-request-DocumentType).
  final pulumi.Input<String?>? documentType,

  /// The document version.
  final pulumi.Input<String?>? documentVersion,

  /// The Sha256 or Sha1 hash created by the system when the document was created.
  final pulumi.Input<String?>? hash,

  /// The hash type of the document. Valid values: `Sha256`, `Sha1`.
  final pulumi.Input<String?>? hashType,

  /// The latest version of the document.
  final pulumi.Input<String?>? latestVersion,

  /// The name of the document.
  final pulumi.Input<String?>? name,

  /// The Amazon Web Services user that created the document.
  final pulumi.Input<String?>? owner,

  /// One or more configuration blocks describing the parameters for the document. See `parameter` block below for details.
  final pulumi.Input<List<DocumentParameter>?>? parameters,

  /// Additional permissions to attach to the document. See Permissions below for details.
  final pulumi.Input<Map<String, String>?>? permissions,

  /// The list of operating system (OS) platforms compatible with this SSM document. Valid values: `Windows`, `Linux`, `MacOS`.
  final pulumi.Input<List<String>?>? platformTypes,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The schema version of the document.
  final pulumi.Input<String?>? schemaVersion,

  /// The status of the SSM document. Valid values: `Creating`, `Active`, `Updating`, `Deleting`, `Failed`.
  final pulumi.Input<String?>? status,

  /// A map of tags to assign to the object. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The target type which defines the kinds of resources the document can run on. For example, `/AWS::EC2::Instance`. For a list of valid resource types, see [AWS resource and property types reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html).
  final pulumi.Input<String?>? targetType,

  /// The version of the artifact associated with the document. For example, `12.6`. This value is unique across all versions of a document, and can't be changed.
  final pulumi.Input<String?>? versionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'attachmentsSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<DocumentAttachmentsSource>,
            List<Map<String, dynamic>>
          >(
            attachmentsSources,
            (value) =>
                pulumi.Input.encodeList<
                  DocumentAttachmentsSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'content': ?content,
      'createdDate': ?createdDate,
      'defaultVersion': ?defaultVersion,
      'description': ?description,
      'documentFormat': ?documentFormat,
      'documentType': ?documentType,
      'documentVersion': ?documentVersion,
      'hash': ?hash,
      'hashType': ?hashType,
      'latestVersion': ?latestVersion,
      'name': ?name,
      'owner': ?owner,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<DocumentParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  DocumentParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'permissions': ?permissions,
      'platformTypes': ?platformTypes,
      'region': ?region,
      'schemaVersion': ?schemaVersion,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetType': ?targetType,
      'versionName': ?versionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      attachmentsSources: pulumi.decodeOptionalInput(
        map['attachmentsSources'],
        (value) =>
            pulumi.decodeObjectList(value, DocumentAttachmentsSource.fromMap),
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      createdDate: pulumi.decodeOptionalInput(
        map['createdDate'],
        pulumi.decodeString,
      ),
      defaultVersion: pulumi.decodeOptionalInput(
        map['defaultVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      documentFormat: pulumi.decodeOptionalInput(
        map['documentFormat'],
        pulumi.decodeString,
      ),
      documentType: pulumi.decodeOptionalInput(
        map['documentType'],
        pulumi.decodeString,
      ),
      documentVersion: pulumi.decodeOptionalInput(
        map['documentVersion'],
        pulumi.decodeString,
      ),
      hash: pulumi.decodeOptionalInput(map['hash'], pulumi.decodeString),
      hashType: pulumi.decodeOptionalInput(
        map['hashType'],
        pulumi.decodeString,
      ),
      latestVersion: pulumi.decodeOptionalInput(
        map['latestVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(value, DocumentParameter.fromMap),
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      platformTypes: pulumi.decodeOptionalInput(
        map['platformTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      schemaVersion: pulumi.decodeOptionalInput(
        map['schemaVersion'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetType: pulumi.decodeOptionalInput(
        map['targetType'],
        pulumi.decodeString,
      ),
      versionName: pulumi.decodeOptionalInput(
        map['versionName'],
        pulumi.decodeString,
      ),
    );
  }
}
