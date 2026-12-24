// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_project_identity.dart';

/// {@template pulumi_cognitive_account_project_account_project_args_doc}
/// The set of arguments for AccountProject.
/// {@endtemplate}
/// {@macro pulumi_cognitive_account_project_account_project_args_doc}
class const AccountProjectArgs({
  /// The ID of the Cognitive Account where the Project should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> cognitiveAccountId,

  /// A description of the Cognitive Account Project.
  final pulumi.Input<String?>? description,

  /// The display name of the Cognitive Account Project.
  final pulumi.Input<String?>? displayName,

  /// An `identity` block as defined below.
  required final pulumi.Input<AccountProjectIdentity> identity,

  /// The Azure Region where the Cognitive Account Project should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Cognitive Account Project. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cognitiveAccountId': cognitiveAccountId,
      'description': ?description,
      'displayName': ?displayName,
      'identity':
          pulumi.Input.mapInputValue<
            AccountProjectIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cognitiveAccountId: pulumi.decodeInput(
        map['cognitiveAccountId'],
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
      identity: pulumi.decodeObjectInput(
        map['identity'],
        AccountProjectIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
