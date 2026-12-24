// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_user_flow_attribute_user_flow_attribute_args_doc}
/// The set of arguments for UserFlowAttribute.
/// {@endtemplate}
/// {@macro pulumi_index_user_flow_attribute_user_flow_attribute_args_doc}
class const UserFlowAttributeArgs({
  /// The data type of the user flow attribute. Possible values are `boolean`, `dateTime`, `int64`, `string` or `stringCollection`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> dataType,

  /// The description of the user flow attribute that is shown to the user at the time of sign-up.
  required final pulumi.Input<String> description,

  /// The display name of the user flow attribute. Changing this forces a new resource to be created.
  required final pulumi.Input<String> displayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType': dataType,
      'description': description,
      'displayName': displayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
    );
  }
}
