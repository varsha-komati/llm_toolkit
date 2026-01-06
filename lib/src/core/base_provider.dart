import 'model_details.dart';
import 'search_query.dart';

abstract class BaseModelProvider {
  Future<List<ModelDetails>> searchModels(SearchQuery query);
  Future<ModelDetails> getModelDetails(String modelId);
  Future<String> downloadModel(
    String modelId,
    String filename, {
    ProgressCallback? onProgress,
  });
  Future<bool> isModelCompatible(String modelId, String filename);
}

typedef ProgressCallback = void Function(double progress);
