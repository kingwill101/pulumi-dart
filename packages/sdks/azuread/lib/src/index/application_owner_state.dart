// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ApplicationOwner resources.
class const ApplicationOwnerState({
  /// The resource ID of the application registration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? applicationId,

  /// The object ID of the owner to assign to the application, typically a user or service principal. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? ownerObjectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'ownerObjectId': ?ownerObjectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      ownerObjectId: pulumi.decodeOptionalInput(
        map['ownerObjectId'],
        pulumi.decodeString,
      ),
    );
  }
}
