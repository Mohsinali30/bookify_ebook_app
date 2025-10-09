import 'package:bookify_app_flutter/data/response/api_response.dart';
import 'package:bookify_app_flutter/models/MoviesModel.dart';
import 'package:bookify_app_flutter/repository/Home_repo.dart';
import 'package:flutter/foundation.dart';

class HomeViewViewModel with ChangeNotifier {
  final HomeRespository myrepo = HomeRespository();

  // use non-nullable ApiResponse with initial loading state
  ApiResponse<MoviesModel> movieslist = ApiResponse.loading();

  void setMoviesResponse(ApiResponse<MoviesModel> response) {
    movieslist = response;
    notifyListeners();
  }

  Future<void> fetchMoviesListApi() async {
    setMoviesResponse(ApiResponse.loading());

    try {
      final MoviesModel value = await myrepo.FetchMoviesList(); // ensure this returns MoviesModel
      if (value == null) {
        setMoviesResponse(ApiResponse.Error('Empty response from server'));
      } else {
        setMoviesResponse(ApiResponse.Success(value));
        if (kDebugMode) print("Value received: ${value.toString()}");
      }
    } catch (e, st) {
      // Log full error & stacktrace for debugging
      if (kDebugMode) {
        print('fetchMoviesListApi Error: $e');
        print('Stacktrace: $st');
      }
      setMoviesResponse(ApiResponse.Error('Failed to load data: ${e.toString()}'));
    }
  }
}
