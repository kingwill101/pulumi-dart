// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_org_template_collection_args_doc}
/// The set of arguments for OrgTemplateCollection.
/// {@endtemplate}
/// {@macro pulumi_api_org_template_collection_args_doc}
class const OrgTemplateCollectionArgs({
  /// deprecated - use DestinationURL instead
  final pulumi.Input<dynamic>? destination,

  /// The destination URL for the template source.
  final pulumi.Input<String?>? destinationURL,

  /// The name of the template source.
  required final pulumi.Input<String> name,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The source URL to fetch templates from.
  required final pulumi.Input<String> sourceURL,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': ?destination,
      'destinationURL': ?destinationURL,
      'name': name,
      'orgName': orgName,
      'sourceURL': sourceURL,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        (value) => value,
      ),
      destinationURL: pulumi.decodeOptionalInput(
        map['destinationURL'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      sourceURL: pulumi.decodeInput(map['sourceURL'], pulumi.decodeString),
    );
  }
}
