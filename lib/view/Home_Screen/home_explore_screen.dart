import 'package:bookify_app_flutter/utils/utils.dart';
import 'package:bookify_app_flutter/view_model/homeview_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/response/status.dart';
import '../../view_model/buttom_Nav_bar.dart';

class HomeExploreScreen extends StatefulWidget {
  const HomeExploreScreen({super.key});

  @override
  State<HomeExploreScreen> createState() => _HomeExploreScreenState();
}

class _HomeExploreScreenState extends State<HomeExploreScreen> {


  HomeViewViewModel homeViewViewModel=HomeViewViewModel();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    homeViewViewModel.fetchMoviesListApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          "Bookify",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.menu, color: Colors.black),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Icon(Icons.notifications_none_outlined, color: Colors.black),
          ),
        ],
      ),
      body: ChangeNotifierProvider<HomeViewViewModel>(
        create: (BuildContext context) =>homeViewViewModel,
        child: Consumer<HomeViewViewModel>(
            builder: (context, value,child) {
              switch (value.movieslist.status!) {
                case Status.Loading:
                  return CircularProgressIndicator();
                case Status.Error:
                  return Text(value.movieslist.message.toString());
                case Status.Successful:
                  return Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton(onPressed: () {},
                              child: Text("Recommended", style: TextStyle(
                                  color: Colors.black))),
                          ElevatedButton(onPressed: () {},
                              child: Text("Best Seller", style: TextStyle(
                                  color: Colors.black))),
                          ElevatedButton(onPressed: () {},
                              child: Text("New Release", style: TextStyle(
                                  color: Colors.black))),
                        ],
                      ),
                      SizedBox(height: 23),
                      Flexible(
                        child: GridView.builder(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          itemCount: value.movieslist.data!.movies!.length,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.62,
                            // adjust to avoid layout overflow
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                          itemBuilder: (BuildContext context, index) {
                            final movie = value.movieslist.data!.movies![index];
                            final poster = movie.posterurl;
                            return Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(blurRadius: 4,
                                      color: Colors.black12,
                                      offset: Offset(0, 2))
                                ],
                              ),
                              padding: EdgeInsets.all(8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Image placeholder area
                                  Container(
                                      width: double.infinity,
                                      height: 300,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color: Colors.grey[200],
                                      ),

                                      child:poster != null && poster.isNotEmpty
                              ? Image.network(
                                poster,
                                fit: BoxFit.cover,
                                errorBuilder: (ctx, err, st) => Center(child: Icon(Icons.broken_image, size: 48)),
                              )
                                    : Center(child: Icon(Icons.image_not_supported, size: 48),
                            ),
                                  ),
                                  SizedBox(height: 8),

                                 Padding(
                                   padding: const EdgeInsets.all(8.0),
                                   child: Row(

                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                     children: [
                                    Expanded(
                                      child: Column(
                                        children: [
                                          SizedBox(
                                            width: double.infinity,
                                            child: Text(
                                              value.movieslist.data!.movies![index].title.toString(),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              softWrap: false,
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                        SizedBox(height: 4),
                                        Text(value.movieslist.data!.movies![index].year.toString(),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                                fontWeight: FontWeight.w300,
                                                color: Colors.black54)),
                                      ],),
                                    ),
                                     SizedBox(width: 30,),
                                   Column(children: [  Text(Utils.avgrating(movie.ratings!).toStringAsFixed(1)),
                                     Icon(Icons.star,color: Colors.yellow,)],),
                                   ],),
                                 )
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      CustomButtomNavBar(currentindex: 0),
                    ],
                  );
              }
            }

        ),

      ),
    );
  }
}
