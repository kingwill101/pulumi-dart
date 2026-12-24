// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Distribution expressions to sweep over values of model settings.
/// &lt;example&gt;
/// Some examples are:
/// ```
/// ModelName = "choice('seresnext', 'resnest50')";
/// LearningRate = "uniform(0.001, 0.01)";
/// LayersToFreeze = "choice(0, 2)";
/// ```</example>
/// For more details on how to compose distribution expressions please check the documentation:
/// https://docs.microsoft.com/en-us/azure/machine-learning/how-to-tune-hyperparameters
/// For more information on the available settings please visit the official documentation:
/// https://docs.microsoft.com/en-us/azure/machine-learning/how-to-auto-train-image-models.
class const ImageModelDistributionSettingsObjectDetectionResponse({
  /// Enable AMSGrad when optimizer is 'adam' or 'adamw'.
  final pulumi.Input<String?>? amsGradient,

  /// Settings for using Augmentations.
  final pulumi.Input<String?>? augmentations,

  /// Value of 'beta1' when optimizer is 'adam' or 'adamw'. Must be a float in the range [0, 1].
  final pulumi.Input<String?>? beta1,

  /// Value of 'beta2' when optimizer is 'adam' or 'adamw'. Must be a float in the range [0, 1].
  final pulumi.Input<String?>? beta2,

  /// Maximum number of detections per image, for all classes. Must be a positive integer.
  /// Note: This settings is not supported for the 'yolov5' algorithm.
  final pulumi.Input<String?>? boxDetectionsPerImage,

  /// During inference, only return proposals with a classification score greater than
  /// BoxScoreThreshold. Must be a float in the range[0, 1].
  final pulumi.Input<String?>? boxScoreThreshold,

  /// Whether to use distributer training.
  final pulumi.Input<String?>? distributed,

  /// Enable early stopping logic during training.
  final pulumi.Input<String?>? earlyStopping,

  /// Minimum number of epochs or validation evaluations to wait before primary metric improvement
  /// is tracked for early stopping. Must be a positive integer.
  final pulumi.Input<String?>? earlyStoppingDelay,

  /// Minimum number of epochs or validation evaluations with no primary metric improvement before
  /// the run is stopped. Must be a positive integer.
  final pulumi.Input<String?>? earlyStoppingPatience,

  /// Enable normalization when exporting ONNX model.
  final pulumi.Input<String?>? enableOnnxNormalization,

  /// Frequency to evaluate validation dataset to get metric scores. Must be a positive integer.
  final pulumi.Input<String?>? evaluationFrequency,

  /// Gradient accumulation means running a configured number of "GradAccumulationStep" steps without
  /// updating the model weights while accumulating the gradients of those steps, and then using
  /// the accumulated gradients to compute the weight updates. Must be a positive integer.
  final pulumi.Input<String?>? gradientAccumulationStep,

  /// Image size for train and validation. Must be a positive integer.
  /// Note: The training run may get into CUDA OOM if the size is too big.
  /// Note: This settings is only supported for the 'yolov5' algorithm.
  final pulumi.Input<String?>? imageSize,

  /// Number of layers to freeze for the model. Must be a positive integer.
  /// For instance, passing 2 as value for 'seresnext' means
  /// freezing layer0 and layer1. For a full list of models supported and details on layer freeze, please
  /// see: https://docs.microsoft.com/en-us/azure/machine-learning/how-to-auto-train-image-models.
  final pulumi.Input<String?>? layersToFreeze,

  /// Initial learning rate. Must be a float in the range [0, 1].
  final pulumi.Input<String?>? learningRate,

  /// Type of learning rate scheduler. Must be 'warmup_cosine' or 'step'.
  final pulumi.Input<String?>? learningRateScheduler,

  /// Maximum size of the image to be rescaled before feeding it to the backbone.
  /// Must be a positive integer. Note: training run may get into CUDA OOM if the size is too big.
  /// Note: This settings is not supported for the 'yolov5' algorithm.
  final pulumi.Input<String?>? maxSize,

  /// Minimum size of the image to be rescaled before feeding it to the backbone.
  /// Must be a positive integer. Note: training run may get into CUDA OOM if the size is too big.
  /// Note: This settings is not supported for the 'yolov5' algorithm.
  final pulumi.Input<String?>? minSize,

  /// Name of the model to use for training.
  /// For more information on the available models please visit the official documentation:
  /// https://docs.microsoft.com/en-us/azure/machine-learning/how-to-auto-train-image-models.
  final pulumi.Input<String?>? modelName,

  /// Model size. Must be 'small', 'medium', 'large', or 'xlarge'.
  /// Note: training run may get into CUDA OOM if the model size is too big.
  /// Note: This settings is only supported for the 'yolov5' algorithm.
  final pulumi.Input<String?>? modelSize,

  /// Value of momentum when optimizer is 'sgd'. Must be a float in the range [0, 1].
  final pulumi.Input<String?>? momentum,

  /// Enable multi-scale image by varying image size by +/- 50%.
  /// Note: training run may get into CUDA OOM if no sufficient GPU memory.
  /// Note: This settings is only supported for the 'yolov5' algorithm.
  final pulumi.Input<String?>? multiScale,

  /// Enable nesterov when optimizer is 'sgd'.
  final pulumi.Input<String?>? nesterov,

  /// IOU threshold used during inference in NMS post processing. Must be float in the range [0, 1].
  final pulumi.Input<String?>? nmsIouThreshold,

  /// Number of training epochs. Must be a positive integer.
  final pulumi.Input<String?>? numberOfEpochs,

  /// Number of data loader workers. Must be a non-negative integer.
  final pulumi.Input<String?>? numberOfWorkers,

  /// Type of optimizer. Must be either 'sgd', 'adam', or 'adamw'.
  final pulumi.Input<String?>? optimizer,

  /// Random seed to be used when using deterministic training.
  final pulumi.Input<String?>? randomSeed,

  /// Value of gamma when learning rate scheduler is 'step'. Must be a float in the range [0, 1].
  final pulumi.Input<String?>? stepLRGamma,

  /// Value of step size when learning rate scheduler is 'step'. Must be a positive integer.
  final pulumi.Input<String?>? stepLRStepSize,

  /// The grid size to use for tiling each image. Note: TileGridSize must not be
  /// None to enable small object detection logic. A string containing two integers in mxn format.
  /// Note: This settings is not supported for the 'yolov5' algorithm.
  final pulumi.Input<String?>? tileGridSize,

  /// Overlap ratio between adjacent tiles in each dimension. Must be float in the range [0, 1).
  /// Note: This settings is not supported for the 'yolov5' algorithm.
  final pulumi.Input<String?>? tileOverlapRatio,

  /// The IOU threshold to use to perform NMS while merging predictions from tiles and image.
  /// Used in validation/ inference. Must be float in the range [0, 1].
  /// Note: This settings is not supported for the 'yolov5' algorithm.
  /// NMS: Non-maximum suppression
  final pulumi.Input<String?>? tilePredictionsNmsThreshold,

  /// Training batch size. Must be a positive integer.
  final pulumi.Input<String?>? trainingBatchSize,

  /// Validation batch size. Must be a positive integer.
  final pulumi.Input<String?>? validationBatchSize,

  /// IOU threshold to use when computing validation metric. Must be float in the range [0, 1].
  final pulumi.Input<String?>? validationIouThreshold,

  /// Metric computation method to use for validation metrics. Must be 'none', 'coco', 'voc', or 'coco_voc'.
  final pulumi.Input<String?>? validationMetricType,

  /// Value of cosine cycle when learning rate scheduler is 'warmup_cosine'. Must be a float in the range [0, 1].
  final pulumi.Input<String?>? warmupCosineLRCycles,

  /// Value of warmup epochs when learning rate scheduler is 'warmup_cosine'. Must be a positive integer.
  final pulumi.Input<String?>? warmupCosineLRWarmupEpochs,

  /// Value of weight decay when optimizer is 'sgd', 'adam', or 'adamw'. Must be a float in the range[0, 1].
  final pulumi.Input<String?>? weightDecay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amsGradient': ?amsGradient,
      'augmentations': ?augmentations,
      'beta1': ?beta1,
      'beta2': ?beta2,
      'boxDetectionsPerImage': ?boxDetectionsPerImage,
      'boxScoreThreshold': ?boxScoreThreshold,
      'distributed': ?distributed,
      'earlyStopping': ?earlyStopping,
      'earlyStoppingDelay': ?earlyStoppingDelay,
      'earlyStoppingPatience': ?earlyStoppingPatience,
      'enableOnnxNormalization': ?enableOnnxNormalization,
      'evaluationFrequency': ?evaluationFrequency,
      'gradientAccumulationStep': ?gradientAccumulationStep,
      'imageSize': ?imageSize,
      'layersToFreeze': ?layersToFreeze,
      'learningRate': ?learningRate,
      'learningRateScheduler': ?learningRateScheduler,
      'maxSize': ?maxSize,
      'minSize': ?minSize,
      'modelName': ?modelName,
      'modelSize': ?modelSize,
      'momentum': ?momentum,
      'multiScale': ?multiScale,
      'nesterov': ?nesterov,
      'nmsIouThreshold': ?nmsIouThreshold,
      'numberOfEpochs': ?numberOfEpochs,
      'numberOfWorkers': ?numberOfWorkers,
      'optimizer': ?optimizer,
      'randomSeed': ?randomSeed,
      'stepLRGamma': ?stepLRGamma,
      'stepLRStepSize': ?stepLRStepSize,
      'tileGridSize': ?tileGridSize,
      'tileOverlapRatio': ?tileOverlapRatio,
      'tilePredictionsNmsThreshold': ?tilePredictionsNmsThreshold,
      'trainingBatchSize': ?trainingBatchSize,
      'validationBatchSize': ?validationBatchSize,
      'validationIouThreshold': ?validationIouThreshold,
      'validationMetricType': ?validationMetricType,
      'warmupCosineLRCycles': ?warmupCosineLRCycles,
      'warmupCosineLRWarmupEpochs': ?warmupCosineLRWarmupEpochs,
      'weightDecay': ?weightDecay,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amsGradient: pulumi.decodeOptionalInput(
        map['amsGradient'],
        pulumi.decodeString,
      ),
      augmentations: pulumi.decodeOptionalInput(
        map['augmentations'],
        pulumi.decodeString,
      ),
      beta1: pulumi.decodeOptionalInput(map['beta1'], pulumi.decodeString),
      beta2: pulumi.decodeOptionalInput(map['beta2'], pulumi.decodeString),
      boxDetectionsPerImage: pulumi.decodeOptionalInput(
        map['boxDetectionsPerImage'],
        pulumi.decodeString,
      ),
      boxScoreThreshold: pulumi.decodeOptionalInput(
        map['boxScoreThreshold'],
        pulumi.decodeString,
      ),
      distributed: pulumi.decodeOptionalInput(
        map['distributed'],
        pulumi.decodeString,
      ),
      earlyStopping: pulumi.decodeOptionalInput(
        map['earlyStopping'],
        pulumi.decodeString,
      ),
      earlyStoppingDelay: pulumi.decodeOptionalInput(
        map['earlyStoppingDelay'],
        pulumi.decodeString,
      ),
      earlyStoppingPatience: pulumi.decodeOptionalInput(
        map['earlyStoppingPatience'],
        pulumi.decodeString,
      ),
      enableOnnxNormalization: pulumi.decodeOptionalInput(
        map['enableOnnxNormalization'],
        pulumi.decodeString,
      ),
      evaluationFrequency: pulumi.decodeOptionalInput(
        map['evaluationFrequency'],
        pulumi.decodeString,
      ),
      gradientAccumulationStep: pulumi.decodeOptionalInput(
        map['gradientAccumulationStep'],
        pulumi.decodeString,
      ),
      imageSize: pulumi.decodeOptionalInput(
        map['imageSize'],
        pulumi.decodeString,
      ),
      layersToFreeze: pulumi.decodeOptionalInput(
        map['layersToFreeze'],
        pulumi.decodeString,
      ),
      learningRate: pulumi.decodeOptionalInput(
        map['learningRate'],
        pulumi.decodeString,
      ),
      learningRateScheduler: pulumi.decodeOptionalInput(
        map['learningRateScheduler'],
        pulumi.decodeString,
      ),
      maxSize: pulumi.decodeOptionalInput(map['maxSize'], pulumi.decodeString),
      minSize: pulumi.decodeOptionalInput(map['minSize'], pulumi.decodeString),
      modelName: pulumi.decodeOptionalInput(
        map['modelName'],
        pulumi.decodeString,
      ),
      modelSize: pulumi.decodeOptionalInput(
        map['modelSize'],
        pulumi.decodeString,
      ),
      momentum: pulumi.decodeOptionalInput(
        map['momentum'],
        pulumi.decodeString,
      ),
      multiScale: pulumi.decodeOptionalInput(
        map['multiScale'],
        pulumi.decodeString,
      ),
      nesterov: pulumi.decodeOptionalInput(
        map['nesterov'],
        pulumi.decodeString,
      ),
      nmsIouThreshold: pulumi.decodeOptionalInput(
        map['nmsIouThreshold'],
        pulumi.decodeString,
      ),
      numberOfEpochs: pulumi.decodeOptionalInput(
        map['numberOfEpochs'],
        pulumi.decodeString,
      ),
      numberOfWorkers: pulumi.decodeOptionalInput(
        map['numberOfWorkers'],
        pulumi.decodeString,
      ),
      optimizer: pulumi.decodeOptionalInput(
        map['optimizer'],
        pulumi.decodeString,
      ),
      randomSeed: pulumi.decodeOptionalInput(
        map['randomSeed'],
        pulumi.decodeString,
      ),
      stepLRGamma: pulumi.decodeOptionalInput(
        map['stepLRGamma'],
        pulumi.decodeString,
      ),
      stepLRStepSize: pulumi.decodeOptionalInput(
        map['stepLRStepSize'],
        pulumi.decodeString,
      ),
      tileGridSize: pulumi.decodeOptionalInput(
        map['tileGridSize'],
        pulumi.decodeString,
      ),
      tileOverlapRatio: pulumi.decodeOptionalInput(
        map['tileOverlapRatio'],
        pulumi.decodeString,
      ),
      tilePredictionsNmsThreshold: pulumi.decodeOptionalInput(
        map['tilePredictionsNmsThreshold'],
        pulumi.decodeString,
      ),
      trainingBatchSize: pulumi.decodeOptionalInput(
        map['trainingBatchSize'],
        pulumi.decodeString,
      ),
      validationBatchSize: pulumi.decodeOptionalInput(
        map['validationBatchSize'],
        pulumi.decodeString,
      ),
      validationIouThreshold: pulumi.decodeOptionalInput(
        map['validationIouThreshold'],
        pulumi.decodeString,
      ),
      validationMetricType: pulumi.decodeOptionalInput(
        map['validationMetricType'],
        pulumi.decodeString,
      ),
      warmupCosineLRCycles: pulumi.decodeOptionalInput(
        map['warmupCosineLRCycles'],
        pulumi.decodeString,
      ),
      warmupCosineLRWarmupEpochs: pulumi.decodeOptionalInput(
        map['warmupCosineLRWarmupEpochs'],
        pulumi.decodeString,
      ),
      weightDecay: pulumi.decodeOptionalInput(
        map['weightDecay'],
        pulumi.decodeString,
      ),
    );
  }
}
