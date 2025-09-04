import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe App',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text("Delicious Recipes", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.pink,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Recipe Image
            Container(
              height: 250,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    "https://assets-eu-01.kc-usercontent.com/559bb7d3-88a4-01c1-79a3-dd4d5b2d2bb0/177b516d-4143-427c-8e20-b30e750f3f39/Strawberry%20Pavlova%20%282%29.jpg?w=3840&q=85&auto=format&lossless=1",
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Recipe Content
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Strawberry Pavlova",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.pink[50],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 16),
                            const SizedBox(width: 4),
                            Text(
                              "4.8",
                              style: TextStyle(
                                color: Colors.pink[800],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Description
                  const Text(
                    "Pavlova is a meringue-based dessert named after the Russian ballerina Anna Pavlova. Pavlova features a crisp crust and soft, light inside, topped with fruit and whipped cream.",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Rating and Reviews
                  Row(
                    children: [
                      Wrap(
                        children: List.generate(5, (index) =>
                        const Icon(Icons.star, color: Colors.amber, size: 20),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        "170 Reviews",
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Prep Time Cards
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      PrepTimeCard(title: "PREP", time: "25 min"),
                      PrepTimeCard(title: "COOK", time: "1 hr"),
                      PrepTimeCard(title: "FEEDS", time: "4-6"),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // Ingredients Section
                  const Text(
                    "Ingredients",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Column(
                    children: [
                      IngredientItem(ingredient: "4 large egg whites, at room temperature"),
                      IngredientItem(ingredient: "1 cup superfine sugar"),
                      IngredientItem(ingredient: "1 tsp white vinegar"),
                      IngredientItem(ingredient: "1 tsp cornstarch"),
                      IngredientItem(ingredient: "1 tsp vanilla extract"),
                      IngredientItem(ingredient: "2 cups fresh strawberries, sliced"),
                      IngredientItem(ingredient: "1 cup heavy cream"),
                      IngredientItem(ingredient: "2 tbsp powdered sugar"),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // Directions Section
                  const Text(
                    "Directions",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const DirectionStep(step: 1, text: "Preheat oven to 300°F (150°C). Line a baking sheet with parchment paper."),
                  const DirectionStep(step: 2, text: "Beat egg whites until stiff peaks form. Gradually add sugar, beating until the meringue is glossy."),
                  const DirectionStep(step: 3, text: "Gently fold in vinegar, cornstarch, and vanilla extract."),
                  const DirectionStep(step: 4, text: "Spread meringue into a circle on the prepared baking sheet, forming a slight depression in the center."),
                  const DirectionStep(step: 5, text: "Bake for 1 hour. Turn off oven and let pavlova cool completely inside."),
                  const DirectionStep(step: 6, text: "Whip cream with powdered sugar until soft peaks form. Spread over cooled pavlova."),
                  const DirectionStep(step: 7, text: "Top with sliced strawberries and serve immediately."),

                  const SizedBox(height: 40),

                  // Save Recipe Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Save Recipe",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: Image.asset("assets/images/Pavlova.png")),
            Expanded(child: Image.asset("assets/images/Pavlova1.png")),
            Expanded(child: Image.asset("assets/images/Pavlova2.png")),
          ],
        )
          ],
        ),
      ),
    );
  }
}

class PrepTimeCard extends StatelessWidget {
  final String title;
  final String time;

  const PrepTimeCard({
    super.key,
    required this.title,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.pink[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.pink[800],
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            time,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class IngredientItem extends StatelessWidget {
  final String ingredient;

  const IngredientItem({
    super.key,
    required this.ingredient,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(Icons.circle, size: 8, color: Colors.pink[300]),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              ingredient,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}

class DirectionStep extends StatelessWidget {
  final int step;
  final String text;

  const DirectionStep({
    super.key,
    required this.step,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: Colors.pink,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Text(
                step.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}