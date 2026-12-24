// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Assigns input data to training, validation, and test sets based on the given filters, data pieces not matched by any filter are ignored. Currently only supported for Datasets containing DataItems. If any of the filters in this message are to match nothing, then they can be set as '-' (the minus sign). Supported only for unstructured Datasets.
class const GoogleCloudAiplatformV1beta1FilterSplitResponse({
  /// A filter on DataItems of the Dataset. DataItems that match this filter are used to test the Model. A filter with same syntax as the one used in DatasetService.ListDataItems may be used. If a single DataItem is matched by more than one of the FilterSplit filters, then it is assigned to the first set that applies to it in the training, validation, test order.
  required final pulumi.Input<String> testFilter,

  /// A filter on DataItems of the Dataset. DataItems that match this filter are used to train the Model. A filter with same syntax as the one used in DatasetService.ListDataItems may be used. If a single DataItem is matched by more than one of the FilterSplit filters, then it is assigned to the first set that applies to it in the training, validation, test order.
  required final pulumi.Input<String> trainingFilter,

  /// A filter on DataItems of the Dataset. DataItems that match this filter are used to validate the Model. A filter with same syntax as the one used in DatasetService.ListDataItems may be used. If a single DataItem is matched by more than one of the FilterSplit filters, then it is assigned to the first set that applies to it in the training, validation, test order.
  required final pulumi.Input<String> validationFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'testFilter': testFilter,
      'trainingFilter': trainingFilter,
      'validationFilter': validationFilter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      testFilter: pulumi.decodeInput(map['testFilter'], pulumi.decodeString),
      trainingFilter: pulumi.decodeInput(
        map['trainingFilter'],
        pulumi.decodeString,
      ),
      validationFilter: pulumi.decodeInput(
        map['validationFilter'],
        pulumi.decodeString,
      ),
    );
  }
}
