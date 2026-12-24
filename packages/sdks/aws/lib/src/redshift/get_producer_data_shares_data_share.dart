// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetProducerDataSharesDataShare({
  /// ARN of the data share.
  required final pulumi.Input<String> dataShareArn,

  /// Identifier of a datashare to show its managing entity.
  required final pulumi.Input<String> managedBy,

  /// ARN of the producer namespace that returns in the list of datashares.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> producerArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataShareArn': dataShareArn,
      'managedBy': managedBy,
      'producerArn': producerArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataShareArn: pulumi.decodeInput(
        map['dataShareArn'],
        pulumi.decodeString,
      ),
      managedBy: pulumi.decodeInput(map['managedBy'], pulumi.decodeString),
      producerArn: pulumi.decodeInput(map['producerArn'], pulumi.decodeString),
    );
  }
}
