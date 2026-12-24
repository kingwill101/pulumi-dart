// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_hosting_traffic_target_split.dart';

class const AppHostingTrafficTarget({
  /// A list of traffic splits that together represent where traffic is being routed.
  /// Structure is documented below.
  required final pulumi.Input<List<AppHostingTrafficTargetSplit>> splits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'splits':
          pulumi.Input.mapInputValue<
            List<AppHostingTrafficTargetSplit>,
            List<Map<String, dynamic>>
          >(
            splits,
            (value) =>
                pulumi.Input.encodeList<
                  AppHostingTrafficTargetSplit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      splits: pulumi.decodeInput(
        map['splits'],
        (value) => pulumi.decodeObjectList(
          value,
          AppHostingTrafficTargetSplit.fromMap,
        ),
      ),
    );
  }
}
