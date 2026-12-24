// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_tune_state_enum_value_response.dart';

/// Definition of AutoTuneOptionsOutput
class const AutoTuneOptionsOutputResponse({
  /// &lt;p&gt;Any errors that occurred while enabling or disabling Auto-Tune.&lt;/p&gt;
  final pulumi.Input<String?>? errorMessage,

  /// &lt;p&gt;The current state of Auto-Tune on the domain.&lt;/p&gt;
  final pulumi.Input<AutoTuneStateEnumValueResponse?>? state,

  /// &lt;p&gt;Whether the domain's off-peak window will be used to deploy Auto-Tune changes rather than a maintenance schedule.&lt;/p&gt;
  final pulumi.Input<bool?>? useOffPeakWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorMessage': ?errorMessage,
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            AutoTuneStateEnumValueResponse,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
      'useOffPeakWindow': ?useOffPeakWindow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalObjectInput(
        map['state'],
        AutoTuneStateEnumValueResponse.fromMap,
      ),
      useOffPeakWindow: pulumi.decodeOptionalInput(
        map['useOffPeakWindow'],
        pulumi.decodeBool,
      ),
    );
  }
}
