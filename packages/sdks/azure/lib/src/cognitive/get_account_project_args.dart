// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognitive_get_account_project_get_account_project_args_doc}
/// Arguments for getAccountProject.
/// {@endtemplate}
/// {@macro pulumi_cognitive_get_account_project_get_account_project_args_doc}
class const GetAccountProjectArgs({
  /// The name of the Cognitive Services Account in which the Project exists.
  required final pulumi.Input<String> cognitiveAccountName,

  /// The name of the Cognitive Services Account Project.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Cognitive Services Account exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cognitiveAccountName': cognitiveAccountName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cognitiveAccountName: pulumi.decodeInput(
        map['cognitiveAccountName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
