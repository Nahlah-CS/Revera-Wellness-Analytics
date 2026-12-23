USE revera_db;

-- 1. ربط Workouts بجدول Users وجدول Mood (مع تعديل الأسماء لمنع التكرار)
ALTER TABLE workouts
ADD CONSTRAINT fk_workouts_users_new
FOREIGN KEY (user_id) REFERENCES users(user_id);

-- 2. ربط Meal_Ingredients بجدول Meals
ALTER TABLE meal_ingredients
ADD CONSTRAINT fk_meal_ingredients_meals
FOREIGN KEY (meal_id) REFERENCES meals(meal_id);

-- 3. ربط Meal_Recipe بجدول Meals
ALTER TABLE meal_recipe
ADD CONSTRAINT fk_meal_recipe_meals
FOREIGN KEY (meal_id) REFERENCES meals(meal_id);

-- 4. ربط User_Meals بجدول Users وجدول Meals
ALTER TABLE user_meals
ADD CONSTRAINT fk_user_meals_users
FOREIGN KEY (user_id) REFERENCES users(user_id),
ADD CONSTRAINT fk_user_meals_meals
FOREIGN KEY (meal_id) REFERENCES meals(meal_id);

-- 5. ربط Meal_Logs بجدول Users
ALTER TABLE meal_logs
ADD CONSTRAINT fk_meal_logs_users
FOREIGN KEY (user_id) REFERENCES users(user_id);
