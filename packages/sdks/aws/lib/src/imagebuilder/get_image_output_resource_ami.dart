// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImageOutputResourceAmi({
  /// Account identifier of the AMI.
  required final pulumi.Input<String> accountId,

  /// Description of the AMI.
  required final pulumi.Input<String> description,

  /// Identifier of the AMI.
  required final pulumi.Input<String> image,

  /// Name of the AMI.
  required final pulumi.Input<String> name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'description': description,
      'image': image,
      'name': name,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
