// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceRepositoryGoo({
  /// Required. The name of the repository.
  required final pulumi.Input<String> name,

  /// Required. The url of the repository.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
