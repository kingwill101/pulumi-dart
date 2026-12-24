// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceGroupManagerActionsSummaryResponseComputeBeta({
  /// The total number of instances in the managed instance group that are scheduled to be abandoned. Abandoning an instance removes it from the managed instance group without deleting it.
  required final pulumi.Input<int> abandoning,

  /// The number of instances in the managed instance group that are scheduled to be created or are currently being created. If the group fails to create any of these instances, it tries again until it creates the instance successfully. If you have disabled creation retries, this field will not be populated; instead, the creatingWithoutRetries field will be populated.
  required final pulumi.Input<int> creating,

  /// The number of instances that the managed instance group will attempt to create. The group attempts to create each instance only once. If the group fails to create any of these instances, it decreases the group's targetSize value accordingly.
  required final pulumi.Input<int> creatingWithoutRetries,

  /// The number of instances in the managed instance group that are scheduled to be deleted or are currently being deleted.
  required final pulumi.Input<int> deleting,

  /// The number of instances in the managed instance group that are running and have no scheduled actions.
  required final pulumi.Input<int> none,

  /// The number of instances in the managed instance group that are scheduled to be recreated or are currently being being recreated. Recreating an instance deletes the existing root persistent disk and creates a new disk from the image that is defined in the instance template.
  required final pulumi.Input<int> recreating,

  /// The number of instances in the managed instance group that are being reconfigured with properties that do not require a restart or a recreate action. For example, setting or removing target pools for the instance.
  required final pulumi.Input<int> refreshing,

  /// The number of instances in the managed instance group that are scheduled to be restarted or are currently being restarted.
  required final pulumi.Input<int> restarting,

  /// The number of instances in the managed instance group that are scheduled to be resumed or are currently being resumed.
  required final pulumi.Input<int> resuming,

  /// The number of instances in the managed instance group that are scheduled to be started or are currently being started.
  required final pulumi.Input<int> starting,

  /// The number of instances in the managed instance group that are scheduled to be stopped or are currently being stopped.
  required final pulumi.Input<int> stopping,

  /// The number of instances in the managed instance group that are scheduled to be suspended or are currently being suspended.
  required final pulumi.Input<int> suspending,

  /// The number of instances in the managed instance group that are being verified. See the managedInstances[].currentAction property in the listManagedInstances method documentation.
  required final pulumi.Input<int> verifying,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abandoning': abandoning,
      'creating': creating,
      'creatingWithoutRetries': creatingWithoutRetries,
      'deleting': deleting,
      'none': none,
      'recreating': recreating,
      'refreshing': refreshing,
      'restarting': restarting,
      'resuming': resuming,
      'starting': starting,
      'stopping': stopping,
      'suspending': suspending,
      'verifying': verifying,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abandoning: pulumi.decodeInput(map['abandoning'], pulumi.decodeInt),
      creating: pulumi.decodeInput(map['creating'], pulumi.decodeInt),
      creatingWithoutRetries: pulumi.decodeInput(
        map['creatingWithoutRetries'],
        pulumi.decodeInt,
      ),
      deleting: pulumi.decodeInput(map['deleting'], pulumi.decodeInt),
      none: pulumi.decodeInput(map['none'], pulumi.decodeInt),
      recreating: pulumi.decodeInput(map['recreating'], pulumi.decodeInt),
      refreshing: pulumi.decodeInput(map['refreshing'], pulumi.decodeInt),
      restarting: pulumi.decodeInput(map['restarting'], pulumi.decodeInt),
      resuming: pulumi.decodeInput(map['resuming'], pulumi.decodeInt),
      starting: pulumi.decodeInput(map['starting'], pulumi.decodeInt),
      stopping: pulumi.decodeInput(map['stopping'], pulumi.decodeInt),
      suspending: pulumi.decodeInput(map['suspending'], pulumi.decodeInt),
      verifying: pulumi.decodeInput(map['verifying'], pulumi.decodeInt),
    );
  }
}
