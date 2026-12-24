// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointMongodbSettings({
  /// Authentication mechanism to access the MongoDB source endpoint. Default is `default`.
  final pulumi.Input<String?>? authMechanism,

  /// Authentication database name. Not used when `authType` is `no`. Default is `admin`.
  final pulumi.Input<String?>? authSource,

  /// Authentication type to access the MongoDB source endpoint. Default is `password`.
  final pulumi.Input<String?>? authType,

  /// Number of documents to preview to determine the document organization. Use this setting when `nestingLevel` is set to `one`. Default is `1000`.
  final pulumi.Input<String?>? docsToInvestigate,

  /// Document ID. Use this setting when `nestingLevel` is set to `none`. Default is `false`.
  final pulumi.Input<String?>? extractDocId,

  /// Specifies either document or table mode. Default is `none`. Valid values are `one` (table mode) and `none` (document mode).
  final pulumi.Input<String?>? nestingLevel,

  /// If `true`, DMS retrieves the entire document from the MongoDB source during migration. Default is `false`.
  final pulumi.Input<bool?>? useUpdateLookup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMechanism': ?authMechanism,
      'authSource': ?authSource,
      'authType': ?authType,
      'docsToInvestigate': ?docsToInvestigate,
      'extractDocId': ?extractDocId,
      'nestingLevel': ?nestingLevel,
      'useUpdateLookup': ?useUpdateLookup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMechanism: pulumi.decodeOptionalInput(
        map['authMechanism'],
        pulumi.decodeString,
      ),
      authSource: pulumi.decodeOptionalInput(
        map['authSource'],
        pulumi.decodeString,
      ),
      authType: pulumi.decodeOptionalInput(
        map['authType'],
        pulumi.decodeString,
      ),
      docsToInvestigate: pulumi.decodeOptionalInput(
        map['docsToInvestigate'],
        pulumi.decodeString,
      ),
      extractDocId: pulumi.decodeOptionalInput(
        map['extractDocId'],
        pulumi.decodeString,
      ),
      nestingLevel: pulumi.decodeOptionalInput(
        map['nestingLevel'],
        pulumi.decodeString,
      ),
      useUpdateLookup: pulumi.decodeOptionalInput(
        map['useUpdateLookup'],
        pulumi.decodeBool,
      ),
    );
  }
}
