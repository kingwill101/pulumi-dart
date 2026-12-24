// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CloudforceOneRequestAsset resources.
class const CloudforceOneRequestAssetState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Defines the asset creation time.
  final pulumi.Input<String?>? created,

  /// Asset description.
  final pulumi.Input<String?>? description,

  /// Asset file type.
  final pulumi.Input<String?>? fileType,

  /// Asset name.
  final pulumi.Input<String?>? name,

  /// Page number of results.
  final pulumi.Input<int?>? page,

  /// Number of results per page.
  final pulumi.Input<int?>? perPage,

  /// UUID.
  final pulumi.Input<String?>? requestId,

  /// Asset file to upload.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'created': ?created,
      'description': ?description,
      'fileType': ?fileType,
      'name': ?name,
      'page': ?page,
      'perPage': ?perPage,
      'requestId': ?requestId,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fileType: pulumi.decodeOptionalInput(
        map['fileType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      page: pulumi.decodeOptionalInput(map['page'], pulumi.decodeInt),
      perPage: pulumi.decodeOptionalInput(map['perPage'], pulumi.decodeInt),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
