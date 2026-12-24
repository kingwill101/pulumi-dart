// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceProviderRegistrationFeature({
  /// Specifies the name of the feature to register.
  ///
  /// &gt; **Note:** Only Preview Features which have an `ApprovalType` of `AutoApproval` can be managed in Terraform, features which require manual approval by Service Teams are unsupported. [More information on Resource Provider Preview Features can be found in this document](https://docs.microsoft.com/rest/api/resources/features)
  required final pulumi.Input<String> name,

  /// Should this feature be Registered or Unregistered?
  required final pulumi.Input<bool> registered,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'registered': registered};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      registered: pulumi.decodeInput(map['registered'], pulumi.decodeBool),
    );
  }
}
