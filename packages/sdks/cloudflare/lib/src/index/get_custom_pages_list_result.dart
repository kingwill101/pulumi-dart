// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCustomPagesListResult({
  required final pulumi.Input<String> createdOn,
  required final pulumi.Input<String> description,
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> modifiedOn,
  required final pulumi.Input<String> previewTarget,
  required final pulumi.Input<List<String>> requiredTokens,

  /// The custom page state.
  /// Available values: "default", "customized".
  required final pulumi.Input<String> state,

  /// The URL associated with the custom page.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'description': description,
      'id': id,
      'modifiedOn': modifiedOn,
      'previewTarget': previewTarget,
      'requiredTokens': requiredTokens,
      'state': state,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      previewTarget: pulumi.decodeInput(
        map['previewTarget'],
        pulumi.decodeString,
      ),
      requiredTokens: pulumi.decodeInput(
        map['requiredTokens'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
