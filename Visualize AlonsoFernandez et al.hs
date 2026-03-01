{-# LANGUAGE MultiParamTypeClasses, FlexibleInstances #-}
module AlonsoFernandezVisualize where

import Visualize
import Data.List (groupBy, minimumBy)
import Data.Ord  (comparing)

-- | ---------------------------
-- | Model Implementation
-- | ---------------------------

-- Alonso-Fernández et al. implements a T-Mon Monitoring Model.
data TMonModel = TMonModel { modelDataTMon :: String  -- Placeholder for the actual model data
                           } deriving (Show)

-- A single record of a student doing something in the game (xAPI-SG trace).
data GameTrace = GameTrace { studentName :: String
                           , actionTaken :: String  -- e.g., "started level", "pressed button"
                           , timeOfEvent :: Double
                           } deriving (Show, Eq)

-- The raw data coming from the students playing the game.
data GameContext = GameContext { classId   :: String
                               , allTraces :: [GameTrace]
                               } deriving (Show, Eq)

-- Calculated exactly what the teacher needs to see.
data ProcessedData = ProcessedData { studentClusters :: [(String, Cluster)]  -- Student and their cluster
                                   , timeMetrics     :: [(String, Double)]   -- Time spent per student
                                   , completionRates :: [(String, Double)]   -- Overall progress
                                   , commonActions   :: [(String, Int)]      -- Specific in-game choices
                                   , atRiskStudent   :: String               -- Student with lowest engagement
                                   } deriving (Show, Eq)

-- The final visual output that a teacher looks at.
data Dashboard = Dashboard { progressCharts  :: [String]  -- e.g., "Bar Chart of Completion"
                           , timeGraphs      :: [String]  -- e.g., "Line Graph of Time Spent"
                           , clusterPlots    :: [String]  -- e.g., "Scatter Plot of Play Styles"
                           , summaryWarnings :: String    -- e.g., "3 students are stuck on Level 2"
                           } deriving (Show, Eq)

-- A cluster index representing a student's play style group.
newtype Cluster = Cluster { clusterId :: Int } deriving (Show, Eq, Ord)

-- This function simulates learning the T-Mon model.
-- Input: a list of game traces from a class session.
-- Output: the learned T-Mon model.
learnTMonModel    :: [GameTrace] -> TMonModel
learnTMonModel _  =  undefined

dataTMon  :: [GameTrace]
dataTMon  =  [trace1, trace2]
  where trace1 = undefined
        trace2 = undefined

instance Model TMonModel [GameTrace] where
  init    =  learnTMonModel dataTMon
  update  =  undefined

-- Predicts the behavioural cluster a student belongs to using the T-Mon model.
-- Input: a student name, a T-Mon model, and the game traces for that student.
-- Output: a predicted cluster index representing their play style.
predict_student_cluster                              :: String -> TMonModel -> [GameTrace] -> Cluster
predict_student_cluster student model studentTraces  =  undefined

-- A placeholder for the Student's engagement parameter.
-- Input: a student name.
-- Output: a calculated engagement score.
studentEngagement    :: String -> Double
studentEngagement _  =  undefined

-- This service uses the visualize function with a T-Mon model.
service_tmon  :: GameContext -> TMonModel -> Dashboard
service_tmon  =  visualize

-- Instance for the T-Mon Monitoring Model.
-- This 'Visualize' instance implements the logic from the Alonso-Fernández et al. paper,
-- which flags the most at-risk student and renders a teacher dashboard.
instance Visualize GameContext TMonModel Dashboard where
  aggregate (GameContext _ traces) model =
    let studentTracePairs  =  groupByStudent traces
        predictedClusters  =  map (\(s, ts) -> (s, predict_student_cluster s model ts)) studentTracePairs
        engagementScores   =  map (\(s, _)  -> (s, studentEngagement s))               studentTracePairs
        (mostAtRisk, _)    =  minimumBy (comparing snd) engagementScores
    in  ProcessedData { studentClusters = predictedClusters
                      , timeMetrics     = undefined
                      , completionRates = engagementScores
                      , commonActions   = undefined
                      , atRiskStudent   = mostAtRisk
                      }
  render = drawDashboard

-- Groups all traces by student name.
-- Input: a flat list of game traces.
-- Output: a list of (studentName, [their traces]) pairs.
groupByStudent    :: [GameTrace] -> [(String, [GameTrace])]
groupByStudent _  =  undefined

-- The 'aggregate' step: looks at all the raw game traces, applies the
-- analysis rules, and organises data about progress, time, and play styles.
processTraces      :: GameContext -> TMonModel -> ProcessedData
processTraces _ _  =  undefined

-- The 'render' step: takes the organised data and turns it into a dashboard.
drawDashboard    :: ProcessedData -> Dashboard
drawDashboard _  =  undefined