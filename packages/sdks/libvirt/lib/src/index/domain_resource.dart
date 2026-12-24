// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_resource_fibre_channel.dart';

class const DomainResource({
  /// Configures the Fibre Channel resource settings for the domain.
  final pulumi.Input<DomainResourceFibreChannel?>? fibreChannel,

  /// Defines the partition resource settings for the domain.
  final pulumi.Input<String?>? partition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fibreChannel':
          ?pulumi.Input.mapOptionalInputValue<
            DomainResourceFibreChannel,
            Map<String, dynamic>
          >(fibreChannel, (value) => value.toMap()),
      'partition': ?partition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fibreChannel: pulumi.decodeOptionalObjectInput(
        map['fibreChannel'],
        DomainResourceFibreChannel.fromMap,
      ),
      partition: pulumi.decodeOptionalInput(
        map['partition'],
        pulumi.decodeString,
      ),
    );
  }
}
