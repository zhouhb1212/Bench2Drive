#!/bin/bash
export CARLA_ROOT=/home/zhb/carla/CARLA_0.9.15
export PYTHONPATH=${CARLA_ROOT}/PythonAPI:${CARLA_ROOT}/PythonAPI/carla:${CARLA_ROOT}/PythonAPI/carla/dist/carla-0.9.15-py3.7-linux-x86_64.egg:scenario_runner:leaderboard:leaderboard/team_code:/media/zhb/新加卷/毕业设计
export SCENARIO_RUNNER_ROOT=scenario_runner
export LEADERBOARD_ROOT=leaderboard
export CHALLENGE_TRACK_CODENAME=SENSORS
export PORT=$1
export TM_PORT=$2
export DEBUG_CHALLENGE=0
export REPETITIONS=1
export RESUME=True
export IS_BENCH2DRIVE=$3
export PLANNER_TYPE=$9
export GPU_RANK=${10}
export ROUTES=$4
export TEAM_AGENT=$5
export TEAM_CONFIG=$6
export CHECKPOINT_ENDPOINT=$7
export SAVE_PATH=$8
CUDA_VISIBLE_DEVICES=${GPU_RANK} /home/zhb/anaconda3/envs/b2d_zoo/bin/python ${LEADERBOARD_ROOT}/leaderboard/leaderboard_evaluator.py \
--routes=${ROUTES} --repetitions=${REPETITIONS} --track=${CHALLENGE_TRACK_CODENAME} \
--checkpoint=${CHECKPOINT_ENDPOINT} --agent=${TEAM_AGENT} --agent-config=${TEAM_CONFIG} \
--debug=${DEBUG_CHALLENGE} --record=${RECORD_PATH} --resume=${RESUME} \
--port=${PORT} --traffic-manager-port=${TM_PORT} --gpu-rank=${GPU_RANK}