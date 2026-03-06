import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:practice/data/model/model.dart';

import 'package:practice/home_screen/widgets/image_item_widget.dart';
import 'package:practice/view_model/home_cubit.dart';
import 'package:practice/view_model/home_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const routeName = 'HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final cubit = HomeCubit();
  List<Articles> arctils = [];

  @override
  void initState() {
    super.initState();
    cubit.getNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff1877F2),
        title: Text('News App', style: Theme.of(context).textTheme.bodyLarge),
        centerTitle: true,
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        bloc: cubit,
        builder: (context, state) {
          if (state is LoadingState) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is ErrorState) {
            return Text("hjv");
          }
          if (state is SuccessState) {
            return ListView.builder(
              itemBuilder: (context, index) {
                return ImageItemWidget(
                  image: state.listOfNews[index].urlToImage ?? dummyImage,
                  title: state.listOfNews[index].title ?? "",
                  onTap: () {},
                );
              },
              itemCount: state.listOfNews.length,
            );
          }

          return Container(color: Colors.orangeAccent, height: 50, width: 50);
        },
      ),
    );
  }
}

String dummyImage =
    'https://images.theconversation.com/files/651621/original/file-20250226-32-jxjhmy.jpg?ixlib=rb-4.1.0&rect=0%2C0%2C5991%2C3997&q=20&auto=format&w=320&fit=clip&dpr=2&usm=12&cs=strip';
String dummyImage2 = 'https://www.instagram.com/sama.osama.5209/';
