{-# LANGUAGE MultiParamTypeClasses, FlexibleInstances, AllowAmbiguousTypes #-}
module AkcapinarPredict where

import Predict
import Data.List (minimumBy)
import Data.Ord  (comparing)

-- | ---------------------------
-- | Model Implementation
-- | ---------------------------

-- Akcapinar et al. implements a k-Nearest Neighbours (kNN) Prediction Model.
-- This is a placeholder for a kNN model.
data KNNModel = KNNModel { trainingData :: [(StudentProfile, Performance)]  -- Placeholder for training data
                         } deriving (Show)

-- The student's online activity profile used as input features.
data StudentProfile = StudentProfile
  { studentId           :: Int
  , questionRatingCount :: Double
  , uniqueSessionDays   :: Double
  , uniqueDaysPosted    :: Double
  , totalPostsCreated   :: Double
  , totalVisits         :: Double
  , totalSessionCount   :: Double
  , tagUsedCount        :: Double
  , tagCreatedCount     :: Double
  , responseCreateCount :: Double
  , totalSessionTime    :: Double
  } deriving (Show, Eq)

-- The predicted academic outcome for a student.
data Performance = Failed | Passed deriving (Show, Eq, Ord)

-- This function simulates learning the kNN model.
-- Input: a list of students with their known performance outcomes.
-- Output: the learned kNN model.
learnKNNModel    :: [(StudentProfile, Performance)] -> KNNModel
learnKNNModel _  =  undefined

dataKNN  :: [(StudentProfile, Performance)]
-- undefined is better. This is for the purpose of illustration.
dataKNN  =  [student1, student2]
  where student1 = undefined
        student2 = undefined

instance Model KNNModel l where
  init    =  learnKNNModel dataKNN
  update  =  undefined

-- Predicts the academic performance of a student using the kNN model.
-- Input: a kNN model and a student profile.
-- Output: a predicted performance outcome (Passed or Failed).
predict_performance             :: KNNModel -> StudentProfile -> Performance
predict_performance model student =  undefined

-- A placeholder for the Student's distance to nearest neighbours.
-- Input: a student profile.
-- Output: a calculated distance score.
studentDistance    :: StudentProfile -> Double
studentDistance _  =  undefined

-- This service uses the predict function with a kNN model.
service_knn  :: KNNModel -> StudentProfile -> Performance
service_knn  =  predict predict_performance

-- Instance for the k-Nearest Neighbours model.
-- This 'Predict' instance implements the logic from the Akcapinar et al. paper,
-- which predicts performance by finding the closest matching student in training data.
instance Predict KNNModel StudentProfile Performance where
  inference model student =
    let neighbourDistances    =  map (\(s, p) -> (p, studentDistance s)) (trainingData model)
        (predictedOutcome, _) =  minimumBy (comparing snd) neighbourDistances
    in  predictedOutcome

-- | ---------------------------
-- | Early Warning Service
-- | ---------------------------

-- This specific function uses the general 'predict' blueprint.
-- It takes a kNN model and a student profile and outputs a performance prediction.
early_warning_service :: KNNModel -> StudentProfile -> Performance
early_warning_service =  predict predict_performance