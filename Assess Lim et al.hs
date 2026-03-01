{-# LANGUAGE MultiParamTypeClasses, FlexibleInstances #-}
module LimAssess where

import Assess
import Data.List (minimumBy)
import Data.Ord  (comparing)

-- | ---------------------------
-- | Model Implementation
-- | ---------------------------

-- Lim et al. implements a Gamified Hybrid Multimodal Assessment (GHMA) Model.
-- This is a placeholder for a GHMA model.
data GHMAModel = GHMAModel { gamificationElements :: [(String, Int)]                     -- Game points per activity
                           , learningPaths        :: [(String, [AssessmentChallenge])]   -- Structured task sequences
                           , allowedTools         :: [Modality]                          -- Permitted submission formats
                           , pastData             :: [(Int, [Double])]                   -- Historical scoring data
                           } deriving (Show)

-- The different formats a student can use to hand in their work.
data Modality = Video | LivePresentation | WebPublication | Report | RolePlay
                deriving (Show, Eq)

-- The student taking the course (The Context).
data Learner = Learner { learnerId :: Int
                       , skills    :: [String]
                       } deriving (Show, Eq)

-- A specific task or test given to the student (The Item).
data AssessmentChallenge = AssessmentChallenge { challengeId :: Int
                                               , difficulty  :: Int
                                               , modality    :: Modality
                                               } deriving (Show, Eq)

-- The actual work the student hands in, plus tracking data on how they worked.
data LearnerResponse = LearnerResponse { responseLearnerId  :: Int
                                       , attemptedChallenge :: AssessmentChallenge
                                       , createdWork        :: Modality
                                       , trackingData       :: [Double]
                                       } deriving (Show, Eq)

-- The final score and personal advice given back to the student.
data AssessmentResult = AssessmentResult { calculatedScore :: Double
                                         , helpfulFeedback :: String
                                         } deriving (Show, Eq, Ord)

-- This function simulates learning the GHMA model.
-- Input: a list of learners with their past assessment results.
-- Output: the learned GHMA model.
learnGHMAModel    :: [(Learner, AssessmentResult)] -> GHMAModel
learnGHMAModel _  =  undefined

dataGHMA  :: [(Learner, AssessmentResult)]
dataGHMA  =  [learner1, learner2]
  where learner1 = undefined
        learner2 = undefined

-- Concrete label type used instead of the ambiguous unconstrained variable.
instance Model GHMAModel [(Learner, AssessmentResult)] where
  init    =  learnGHMAModel dataGHMA
  update  =  undefined

-- Predicts the assessment score a learner would get on a given challenge using the GHMA model.
-- Input: a learner, a GHMA model, and an assessment challenge.
-- Output: a predicted assessment result for that challenge.
predict_challenge_score                          :: Learner -> GHMAModel -> AssessmentChallenge -> AssessmentResult
predict_challenge_score learner model challenge  =  undefined

-- A placeholder for the performance parameter derived from a learner's submitted response.
-- Input: a learner response.
-- Output: a calculated performance score.
-- Note: operates on LearnerResponse so it is available inside 'evaluate',
-- which only receives the model and the list of responses.
learnerPerformance    :: LearnerResponse -> Double
learnerPerformance _  =  undefined

-- This service uses the assess function with a GHMA model.
service_ghma  :: Learner -> GHMAModel -> [AssessmentChallenge] -> AssessmentResult
service_ghma  =  assess

-- Instance for the GHMA Model.
-- This 'Assess' instance implements the logic from the Lim et al. paper,
-- which grades the student by finding the challenge with the lowest performance gap.
instance Assess Learner GHMAModel AssessmentResult where
  gather   = gatherStudentWork
  evaluate model responses =
    let challengeScores      =  map (\r -> (r, learnerPerformance r)) responses
        (closestResponse, _) =  minimumBy (comparing snd) challengeScores
        placeholderLearner   =  undefined
    in  predict_challenge_score placeholderLearner model (attemptedChallenge closestResponse)

-- The 'gather' step: collects the student's finished work across all given challenges.
gatherStudentWork      :: Learner -> [AssessmentChallenge] -> [LearnerResponse]
gatherStudentWork _ _  =  undefined

-- The 'evaluate' step: uses the course rules to grade the work and write advice.
evaluateWork       :: GHMAModel -> [LearnerResponse] -> AssessmentResult
evaluateWork _ _   =  undefined