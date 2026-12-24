// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2ServiceAssociatedSystem({
  /// ARN of the system to associate with the service.
  required final pulumi.Input<String> systemArn,

  /// List of user journey identifiers that associate the system with the service.
  final pulumi.Input<List<String>?>? userJourneyIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'systemArn': systemArn,
      'userJourneyIds': ?userJourneyIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      systemArn: pulumi.decodeInput(map['systemArn'], pulumi.decodeString),
      userJourneyIds: pulumi.decodeOptionalInput(
        map['userJourneyIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
