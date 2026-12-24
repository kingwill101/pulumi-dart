// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiPipelineJobJobDetailPipelineRunContext({
  /// (Output)
  /// Task create time.
  final pulumi.Input<String?>? createTime,

  /// (Output)
  /// Description of the Context.
  final pulumi.Input<String?>? description,

  /// The display name of the Pipeline. The name can be up to 128 characters long and can consist of any UTF-8 characters.
  final pulumi.Input<String?>? displayName,

  /// (Output)
  /// An eTag used to perform consistent read-modify-write updates.
  final pulumi.Input<String?>? etag,

  /// The labels with user-defined metadata to organize PipelineJob.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// (Output)
  /// Properties of the Context.
  final pulumi.Input<String?>? metadata,

  /// (Output)
  /// The resource name of the Context.
  final pulumi.Input<String?>? name,

  /// (Output)
  /// A list of resource names of Contexts that are parents of this Context.
  final pulumi.Input<List<String>?>? parentContexts,

  /// (Output)
  /// The title of the schema describing the metadata.
  final pulumi.Input<String?>? schemaTitle,

  /// (Output)
  /// The version of the schema in schemaName to use.
  final pulumi.Input<String?>? schemaVersion,

  /// (Output)
  /// Timestamp when this Context was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'labels': ?labels,
      'metadata': ?metadata,
      'name': ?name,
      'parentContexts': ?parentContexts,
      'schemaTitle': ?schemaTitle,
      'schemaVersion': ?schemaVersion,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentContexts: pulumi.decodeOptionalInput(
        map['parentContexts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      schemaTitle: pulumi.decodeOptionalInput(
        map['schemaTitle'],
        pulumi.decodeString,
      ),
      schemaVersion: pulumi.decodeOptionalInput(
        map['schemaVersion'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
