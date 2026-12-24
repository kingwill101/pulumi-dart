// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mlflow_model_job_input_response.dart';

/// Settings used for training the model.
/// For more information on the available settings please visit the official documentation:
/// https://docs.microsoft.com/en-us/azure/machine-learning/how-to-auto-train-image-models.
class ImageModelSettingsObjectDetectionResponse {
  /// Settings for advanced scenarios.
  final pulumi.Input<String?>? advancedSettings;

  /// Enable AMSGrad when optimizer is 'adam' or 'adamw'.
  final pulumi.Input<bool?>? amsGradient;

  /// Settings for using Augmentations.
  final pulumi.Input<String?>? augmentations;

  /// Value of 'beta1' when optimizer is 'adam' or 'adamw'. Must be a float in the range [0, 1].
  final pulumi.Input<double?>? beta1;

  /// Value of 'beta2' when optimizer is 'adam' or 'adamw'. Must be a float in the range [0, 1].
  final pulumi.Input<double?>? beta2;

  /// Maximum number of detections per image, for all classes. Must be a positive integer.
  /// Note: This settings is not supported for the 'yolov5' algorithm.
  final pulumi.Input<int?>? boxDetectionsPerImage;

  /// During inference, only return proposals with a classification score greater than
  /// BoxScoreThreshold. Must be a float in the range[0, 1].
  final pulumi.Input<double?>? boxScoreThreshold;

  /// Frequency to store model checkpoints. Must be a positive integer.
  final pulumi.Input<int?>? checkpointFrequency;

  /// The pretrained checkpoint model for incremental training.
  final pulumi.Input<MLFlowModelJobInputResponse?>? checkpointModel;

  /// The id of a previous run that has a pretrained checkpoint for incremental training.
  final pulumi.Input<String?>? checkpointRunId;

  /// Whether to use distributed training.
  final pulumi.Input<bool?>? distributed;

  /// Enable early stopping logic during training.
  final pulumi.Input<bool?>? earlyStopping;

  /// Minimum number of epochs or validation evaluations to wait before primary metric improvement
  /// is tracked for early stopping. Must be a positive integer.
  final pulumi.Input<int?>? earlyStoppingDelay;

  /// Minimum number of epochs or validation evaluations with no primary metric improvement before
  /// the run is stopped. Must be a positive integer.
  final pulumi.Input<int?>? earlyStoppingPatience;

  /// Enable normalization when exporting ONNX model.
  final pulumi.Input<bool?>? enableOnnxNormalization;

  /// Frequency to evaluate validation dataset to get metric scores. Must be a positive integer.
  final pulumi.Input<int?>? evaluationFrequency;

  /// Gradient accumulation means running a configured number of "GradAccumulationStep" steps without
  /// updating the model weights while accumulating the gradients of those steps, and then using
  /// the accumulated gradients to compute the weight updates. Must be a positive integer.
  final pulumi.Input<int?>? gradientAccumulationStep;

  /// Image size for train and validation. Must be a positive integer.
  /// Note: The training run may get into CUDA OOM if the size is too big.
  /// Note: This settings is only supported for the 'yolov5' algorithm.
  final pulumi.Input<int?>? imageSize;

  /// Number of layers to freeze for the model. Must be a positive integer.
  /// For instance, passing 2 as value for 'seresnext' means
  /// freezing layer0 and layer1. For a full list of models supported and details on layer freeze, please
  /// see: https://docs.microsoft.com/en-us/azure/machine-learning/how-to-auto-train-image-models.
  final pulumi.Input<int?>? layersToFreeze;

  /// Initial learning rate. Must be a float in the range [0, 1].
  final pulumi.Input<double?>? learningRate;

  /// Learning rate scheduler enum.
  final pulumi.Input<String?>? learningRateScheduler;

  /// Maximum size of the image to be rescaled before feeding it to the backbone.
  /// Must be a positive integer. Note: training run may get into CUDA OOM if the size is too big.
  /// Note: This settings is not supported for the 'yolov5' algorithm.
  final pulumi.Input<int?>? maxSize;

  /// Minimum size of the image to be rescaled before feeding it to the backbone.
  /// Must be a positive integer. Note: training run may get into CUDA OOM if the size is too big.
  /// Note: This settings is not supported for the 'yolov5' algorithm.
  final pulumi.Input<int?>? minSize;

  /// Name of the model to use for training.
  /// For more information on the available models please visit the official documentation:
  /// https://docs.microsoft.com/en-us/azure/machine-learning/how-to-auto-train-image-models.
  final pulumi.Input<String?>? modelName;

  /// Image model size.
  final pulumi.Input<String?>? modelSize;

  /// Value of momentum when optimizer is 'sgd'. Must be a float in the range [0, 1].
  final pulumi.Input<double?>? momentum;

  /// Enable multi-scale image by varying image size by +/- 50%.
  /// Note: training run may get into CUDA OOM if no sufficient GPU memory.
  /// Note: This settings is only supported for the 'yolov5' algorithm.
  final pulumi.Input<bool?>? multiScale;

  /// Enable nesterov when optimizer is 'sgd'.
  final pulumi.Input<bool?>? nesterov;

  /// IOU threshold used during inference in NMS post processing. Must be a float in the range [0, 1].
  final pulumi.Input<double?>? nmsIouThreshold;

  /// Number of training epochs. Must be a positive integer.
  final pulumi.Input<int?>? numberOfEpochs;

  /// Number of data loader workers. Must be a non-negative integer.
  final pulumi.Input<int?>? numberOfWorkers;

  /// Stochastic optimizer for image models.
  final pulumi.Input<String?>? optimizer;

  /// Random seed to be used when using deterministic training.
  final pulumi.Input<int?>? randomSeed;

  /// Value of gamma when learning rate scheduler is 'step'. Must be a float in the range [0, 1].
  final pulumi.Input<double?>? stepLRGamma;

  /// Value of step size when learning rate scheduler is 'step'. Must be a positive integer.
  final pulumi.Input<int?>? stepLRStepSize;

  /// The grid size to use for tiling each image. Note: TileGridSize must not be
  /// None to enable small object detection logic. A string containing two integers in mxn format.
  /// Note: This settings is not supported for the 'yolov5' algorithm.
  final pulumi.Input<String?>? tileGridSize;

  /// Overlap ratio between adjacent tiles in each dimension. Must be float in the range [0, 1).
  /// Note: This settings is not supported for the 'yolov5' algorithm.
  final pulumi.Input<double?>? tileOverlapRatio;

  /// The IOU threshold to use to perform NMS while merging predictions from tiles and image.
  /// Used in validation/ inference. Must be float in the range [0, 1].
  /// Note: This settings is not supported for the 'yolov5' algorithm.
  final pulumi.Input<double?>? tilePredictionsNmsThreshold;

  /// Training batch size. Must be a positive integer.
  final pulumi.Input<int?>? trainingBatchSize;

  /// Validation batch size. Must be a positive integer.
  final pulumi.Input<int?>? validationBatchSize;

  /// IOU threshold to use when computing validation metric. Must be float in the range [0, 1].
  final pulumi.Input<double?>? validationIouThreshold;

  /// Metric computation method to use for validation metrics in image tasks.
  final pulumi.Input<String?>? validationMetricType;

  /// Value of cosine cycle when learning rate scheduler is 'warmup_cosine'. Must be a float in the range [0, 1].
  final pulumi.Input<double?>? warmupCosineLRCycles;

  /// Value of warmup epochs when learning rate scheduler is 'warmup_cosine'. Must be a positive integer.
  final pulumi.Input<int?>? warmupCosineLRWarmupEpochs;

  /// Value of weight decay when optimizer is 'sgd', 'adam', or 'adamw'. Must be a float in the range[0, 1].
  final pulumi.Input<double?>? weightDecay;

  /// Creates a new [ImageModelSettingsObjectDetectionResponse].
  /// [advancedSettings] Settings for advanced scenarios.
  /// [amsGradient] Enable AMSGrad when optimizer is 'adam' or 'adamw'.
  /// [augmentations] Settings for using Augmentations.
  /// [beta1] Value of 'beta1' when optimizer is 'adam' or 'adamw'. Must be a float in the range [0, 1].
  /// [beta2] Value of 'beta2' when optimizer is 'adam' or 'adamw'. Must be a float in the range [0, 1].
  /// [boxDetectionsPerImage] Maximum number of detections per image, for all classes. Must be a positive integer.
  /// [boxScoreThreshold] During inference, only return proposals with a classification score greater than
  /// [checkpointFrequency] Frequency to store model checkpoints. Must be a positive integer.
  /// [checkpointModel] The pretrained checkpoint model for incremental training.
  /// [checkpointRunId] The id of a previous run that has a pretrained checkpoint for incremental training.
  /// [distributed] Whether to use distributed training.
  /// [earlyStopping] Enable early stopping logic during training.
  /// [earlyStoppingDelay] Minimum number of epochs or validation evaluations to wait before primary metric improvement
  /// [earlyStoppingPatience] Minimum number of epochs or validation evaluations with no primary metric improvement before
  /// [enableOnnxNormalization] Enable normalization when exporting ONNX model.
  /// [evaluationFrequency] Frequency to evaluate validation dataset to get metric scores. Must be a positive integer.
  /// [gradientAccumulationStep] Gradient accumulation means running a configured number of "GradAccumulationStep" steps without
  /// [imageSize] Image size for train and validation. Must be a positive integer.
  /// [layersToFreeze] Number of layers to freeze for the model. Must be a positive integer.
  /// [learningRate] Initial learning rate. Must be a float in the range [0, 1].
  /// [learningRateScheduler] Learning rate scheduler enum.
  /// [maxSize] Maximum size of the image to be rescaled before feeding it to the backbone.
  /// [minSize] Minimum size of the image to be rescaled before feeding it to the backbone.
  /// [modelName] Name of the model to use for training.
  /// [modelSize] Image model size.
  /// [momentum] Value of momentum when optimizer is 'sgd'. Must be a float in the range [0, 1].
  /// [multiScale] Enable multi-scale image by varying image size by +/- 50%.
  /// [nesterov] Enable nesterov when optimizer is 'sgd'.
  /// [nmsIouThreshold] IOU threshold used during inference in NMS post processing. Must be a float in the range [0, 1].
  /// [numberOfEpochs] Number of training epochs. Must be a positive integer.
  /// [numberOfWorkers] Number of data loader workers. Must be a non-negative integer.
  /// [optimizer] Stochastic optimizer for image models.
  /// [randomSeed] Random seed to be used when using deterministic training.
  /// [stepLRGamma] Value of gamma when learning rate scheduler is 'step'. Must be a float in the range [0, 1].
  /// [stepLRStepSize] Value of step size when learning rate scheduler is 'step'. Must be a positive integer.
  /// [tileGridSize] The grid size to use for tiling each image. Note: TileGridSize must not be
  /// [tileOverlapRatio] Overlap ratio between adjacent tiles in each dimension. Must be float in the range [0, 1).
  /// [tilePredictionsNmsThreshold] The IOU threshold to use to perform NMS while merging predictions from tiles and image.
  /// [trainingBatchSize] Training batch size. Must be a positive integer.
  /// [validationBatchSize] Validation batch size. Must be a positive integer.
  /// [validationIouThreshold] IOU threshold to use when computing validation metric. Must be float in the range [0, 1].
  /// [validationMetricType] Metric computation method to use for validation metrics in image tasks.
  /// [warmupCosineLRCycles] Value of cosine cycle when learning rate scheduler is 'warmup_cosine'. Must be a float in the range [0, 1].
  /// [warmupCosineLRWarmupEpochs] Value of warmup epochs when learning rate scheduler is 'warmup_cosine'. Must be a positive integer.
  /// [weightDecay] Value of weight decay when optimizer is 'sgd', 'adam', or 'adamw'. Must be a float in the range[0, 1].
  new({
    this.advancedSettings,
    this.amsGradient,
    this.augmentations,
    this.beta1,
    this.beta2,
    this.boxDetectionsPerImage,
    this.boxScoreThreshold,
    this.checkpointFrequency,
    this.checkpointModel,
    this.checkpointRunId,
    this.distributed,
    this.earlyStopping,
    this.earlyStoppingDelay,
    this.earlyStoppingPatience,
    this.enableOnnxNormalization,
    this.evaluationFrequency,
    this.gradientAccumulationStep,
    this.imageSize,
    this.layersToFreeze,
    this.learningRate,
    pulumi.Input<String?>? learningRateScheduler,
    this.maxSize,
    this.minSize,
    this.modelName,
    pulumi.Input<String?>? modelSize,
    this.momentum,
    this.multiScale,
    this.nesterov,
    this.nmsIouThreshold,
    this.numberOfEpochs,
    this.numberOfWorkers,
    pulumi.Input<String?>? optimizer,
    this.randomSeed,
    this.stepLRGamma,
    this.stepLRStepSize,
    this.tileGridSize,
    this.tileOverlapRatio,
    this.tilePredictionsNmsThreshold,
    this.trainingBatchSize,
    this.validationBatchSize,
    this.validationIouThreshold,
    pulumi.Input<String?>? validationMetricType,
    this.warmupCosineLRCycles,
    this.warmupCosineLRWarmupEpochs,
    this.weightDecay,
  }) : learningRateScheduler =
           learningRateScheduler ?? pulumi.Input.fromValue('None'),
       modelSize = modelSize ?? pulumi.Input.fromValue('None'),
       optimizer = optimizer ?? pulumi.Input.fromValue('None'),
       validationMetricType =
           validationMetricType ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedSettings': ?advancedSettings,
      'amsGradient': ?amsGradient,
      'augmentations': ?augmentations,
      'beta1': ?beta1,
      'beta2': ?beta2,
      'boxDetectionsPerImage': ?boxDetectionsPerImage,
      'boxScoreThreshold': ?boxScoreThreshold,
      'checkpointFrequency': ?checkpointFrequency,
      'checkpointModel':
          ?pulumi.Input.mapOptionalInputValue<
            MLFlowModelJobInputResponse,
            Map<String, dynamic>
          >(checkpointModel, (value) => value.toMap()),
      'checkpointRunId': ?checkpointRunId,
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
      advancedSettings: pulumi.decodeOptionalInput(
        map['advancedSettings'],
        pulumi.decodeString,
      ),
      amsGradient: pulumi.decodeOptionalInput(
        map['amsGradient'],
        pulumi.decodeBool,
      ),
      augmentations: pulumi.decodeOptionalInput(
        map['augmentations'],
        pulumi.decodeString,
      ),
      beta1: pulumi.decodeOptionalInput(map['beta1'], pulumi.decodeNumber),
      beta2: pulumi.decodeOptionalInput(map['beta2'], pulumi.decodeNumber),
      boxDetectionsPerImage: pulumi.decodeOptionalInput(
        map['boxDetectionsPerImage'],
        pulumi.decodeInt,
      ),
      boxScoreThreshold: pulumi.decodeOptionalInput(
        map['boxScoreThreshold'],
        pulumi.decodeNumber,
      ),
      checkpointFrequency: pulumi.decodeOptionalInput(
        map['checkpointFrequency'],
        pulumi.decodeInt,
      ),
      checkpointModel: pulumi.decodeOptionalObjectInput(
        map['checkpointModel'],
        MLFlowModelJobInputResponse.fromMap,
      ),
      checkpointRunId: pulumi.decodeOptionalInput(
        map['checkpointRunId'],
        pulumi.decodeString,
      ),
      distributed: pulumi.decodeOptionalInput(
        map['distributed'],
        pulumi.decodeBool,
      ),
      earlyStopping: pulumi.decodeOptionalInput(
        map['earlyStopping'],
        pulumi.decodeBool,
      ),
      earlyStoppingDelay: pulumi.decodeOptionalInput(
        map['earlyStoppingDelay'],
        pulumi.decodeInt,
      ),
      earlyStoppingPatience: pulumi.decodeOptionalInput(
        map['earlyStoppingPatience'],
        pulumi.decodeInt,
      ),
      enableOnnxNormalization: pulumi.decodeOptionalInput(
        map['enableOnnxNormalization'],
        pulumi.decodeBool,
      ),
      evaluationFrequency: pulumi.decodeOptionalInput(
        map['evaluationFrequency'],
        pulumi.decodeInt,
      ),
      gradientAccumulationStep: pulumi.decodeOptionalInput(
        map['gradientAccumulationStep'],
        pulumi.decodeInt,
      ),
      imageSize: pulumi.decodeOptionalInput(map['imageSize'], pulumi.decodeInt),
      layersToFreeze: pulumi.decodeOptionalInput(
        map['layersToFreeze'],
        pulumi.decodeInt,
      ),
      learningRate: pulumi.decodeOptionalInput(
        map['learningRate'],
        pulumi.decodeNumber,
      ),
      learningRateScheduler: pulumi.decodeOptionalInput(
        map['learningRateScheduler'],
        pulumi.decodeString,
      ),
      maxSize: pulumi.decodeOptionalInput(map['maxSize'], pulumi.decodeInt),
      minSize: pulumi.decodeOptionalInput(map['minSize'], pulumi.decodeInt),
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
        pulumi.decodeNumber,
      ),
      multiScale: pulumi.decodeOptionalInput(
        map['multiScale'],
        pulumi.decodeBool,
      ),
      nesterov: pulumi.decodeOptionalInput(map['nesterov'], pulumi.decodeBool),
      nmsIouThreshold: pulumi.decodeOptionalInput(
        map['nmsIouThreshold'],
        pulumi.decodeNumber,
      ),
      numberOfEpochs: pulumi.decodeOptionalInput(
        map['numberOfEpochs'],
        pulumi.decodeInt,
      ),
      numberOfWorkers: pulumi.decodeOptionalInput(
        map['numberOfWorkers'],
        pulumi.decodeInt,
      ),
      optimizer: pulumi.decodeOptionalInput(
        map['optimizer'],
        pulumi.decodeString,
      ),
      randomSeed: pulumi.decodeOptionalInput(
        map['randomSeed'],
        pulumi.decodeInt,
      ),
      stepLRGamma: pulumi.decodeOptionalInput(
        map['stepLRGamma'],
        pulumi.decodeNumber,
      ),
      stepLRStepSize: pulumi.decodeOptionalInput(
        map['stepLRStepSize'],
        pulumi.decodeInt,
      ),
      tileGridSize: pulumi.decodeOptionalInput(
        map['tileGridSize'],
        pulumi.decodeString,
      ),
      tileOverlapRatio: pulumi.decodeOptionalInput(
        map['tileOverlapRatio'],
        pulumi.decodeNumber,
      ),
      tilePredictionsNmsThreshold: pulumi.decodeOptionalInput(
        map['tilePredictionsNmsThreshold'],
        pulumi.decodeNumber,
      ),
      trainingBatchSize: pulumi.decodeOptionalInput(
        map['trainingBatchSize'],
        pulumi.decodeInt,
      ),
      validationBatchSize: pulumi.decodeOptionalInput(
        map['validationBatchSize'],
        pulumi.decodeInt,
      ),
      validationIouThreshold: pulumi.decodeOptionalInput(
        map['validationIouThreshold'],
        pulumi.decodeNumber,
      ),
      validationMetricType: pulumi.decodeOptionalInput(
        map['validationMetricType'],
        pulumi.decodeString,
      ),
      warmupCosineLRCycles: pulumi.decodeOptionalInput(
        map['warmupCosineLRCycles'],
        pulumi.decodeNumber,
      ),
      warmupCosineLRWarmupEpochs: pulumi.decodeOptionalInput(
        map['warmupCosineLRWarmupEpochs'],
        pulumi.decodeInt,
      ),
      weightDecay: pulumi.decodeOptionalInput(
        map['weightDecay'],
        pulumi.decodeNumber,
      ),
    );
  }
}
