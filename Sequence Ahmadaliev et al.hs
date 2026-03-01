{-# LANGUAGE MultiParamTypeClasses, FlexibleInstances, AllowAmbiguousTypes #-}
module AhmadalievSequence where

import Sequence
import Data.List (minimumBy)
import Data.Ord  (comparing)

-- | ---------------------------
-- | Model Implementation
-- | ---------------------------

-- Ahmadaliev et al. implements an Overlay User Model (OUM).
-- This is a placeholder for an OUM model.
data OverlayUserModel = OverlayUserModel { knownTopics :: [String]  -- Placeholder for known topics
                                         , skillLevels :: [Double]  -- Placeholder for skill levels
                                         } deriving (Show)

-- A specific learning task or object (The Item).
data LearningActivity = LearningActivity { activityId :: Int
                                         , difficulty :: Double
                                         , duration   :: Double
                                         } deriving (Show, Eq)

-- The student's current situation, including their goals and limits (The Context).
data LearnerContext = LearnerContext { studentId   :: Int
                                    , targetLevel :: Double
                                    , timeLimit   :: Double
                                    , style       :: String
                                    } deriving (Show, Eq)

-- This function simulates learning the Overlay User Model.
-- Input: a list of students with their known topics and skill levels.
-- Output: the learned OUM model.
learnOUModel    :: [LearnerContext] -> OverlayUserModel
learnOUModel _  =  undefined

dataOUM  :: [LearnerContext]
dataOUM  =  [student1, student2]
  where student1 = undefined
        student2 = undefined

instance Model OverlayUserModel l where
  init    =  learnOUModel dataOUM
  update  =  undefined

-- Predicts the difficulty score of a given activity for a student using the OUM.
-- Input: a learner context, an OUM model, and a learning activity.
-- Output: a predicted difficulty score for that activity.
predict_activity_difficulty                              :: LearnerContext -> OverlayUserModel -> LearningActivity -> Double
predict_activity_difficulty student model activity       =  undefined

-- A placeholder for the Student's current skill parameter.
-- Input: a learner context.
-- Output: a calculated skill score.
studentSkill      :: LearnerContext -> Double
studentSkill _    =  undefined

-- This service uses the sequenceNext function with an Overlay User Model.
service_oum  :: LearnerContext -> OverlayUserModel -> LearningActivity
service_oum  =  sequenceNext findPossibleActivities applyMathProgramming

-- Instance for the Overlay User Model.
-- This 'Sequence' instance implements the logic from the Ahmadaliev et al. paper,
-- which picks the activity with the closest difficulty to the student's current skill.
instance Sequence LearnerContext OverlayUserModel LearningActivity where
  eligible student                        =  findPossibleActivities student
  pickNext model possibleActivities       =
    let predictedDifficulties   =  map (\a -> (a, predict_activity_difficulty undefined model a)) possibleActivities
        (bestActivity, _)       =  minimumBy (comparing snd) predictedDifficulties
    in  bestActivity

-- The 'eligible' step: looks at the student's context (like their time limit)
-- and finds all activities that could possibly fit.
findPossibleActivities    :: LearnerContext -> [LearningActivity]
findPossibleActivities _  =  undefined

-- The 'pickNext' step: uses the Overlay User Model and mathematical programming
-- to choose the single most optimal next activity from the possible list.
applyMathProgramming        :: OverlayUserModel -> [LearningActivity] -> LearningActivity
applyMathProgramming _ _    =  undefined

-- This specific function uses the general 'sequenceNext'.
-- It forces the system to output one specific learning activity the student must do next.
sequence_activity_service :: LearnerContext -> OverlayUserModel -> LearningActivity
sequence_activity_service student model =
  sequenceNext findPossibleActivities applyMathProgramming student model