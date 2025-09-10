import 'package:flutter/material.dart';
import 'package:movie_app/tools/api_services.dart';
import 'package:movie_app/tools/movie_model.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class MovieDialog extends StatefulWidget {
  final MovieModel movie;
  MovieDialog({required this.movie});

  @override
  _MovieDialogState createState() => _MovieDialogState();
}

class _MovieDialogState extends State<MovieDialog> {
  YoutubePlayerController? _controller;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTrailer();
  }

  Future<void> _loadTrailer() async {
    final api = ApiServices();
    final trailerUrl = await api.getMovieTrailer(widget.movie.id);

    if (trailerUrl != null) {
      final videoId = YoutubePlayer.convertUrlToId(trailerUrl);
      if (videoId != null) {
        setState(() {
          _controller = YoutubePlayerController(
            initialVideoId: videoId,
            flags: YoutubePlayerFlags(autoPlay: false, mute: false),
          );
          isLoading = false;
        });
      }
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.black87,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        widget.movie.title,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      content: isLoading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _controller != null
                      ? YoutubePlayer(
                          controller: _controller!,
                          showVideoProgressIndicator: true,
                        )
                      : Text(
                          "No trailer available",
                          style: TextStyle(color: Colors.white70),
                        ),
                  SizedBox(height: 16),
                  Text(
                    "Overview:",
                    style: TextStyle(
                      color: Colors.amber,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    widget.movie.overview.isNotEmpty
                        ? widget.movie.overview
                        : "No overview available",
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  SizedBox(height: 12),
                  Text(
                    widget.movie.releaseDate,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.white54,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        widget.movie.rating.toString(),
                        style: TextStyle(
                          color: Colors.yellowAccent,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.star_rate,
                        color: Colors.yellowAccent,
                        size: 14,
                      ),
                    ],
                  ),
                ],
              ),
            ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(
            'Close',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}
