class SchedulesController < ApplicationController
  def index
    @schedules = Schedule.active.order(:start_date)
  end

  def show
    @schedule = Schedule.active.find(params[:id])
  end

  def edit
    @schedule = Schedule.active.find(params[:id])
  end

  def update
    @schedule = Schedule.find(params[:id])
    if @schedule.update(schedule_params)
      redirect_to schedule_path(@schedule), notice: "予定を更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def new
    @schedule = Schedule.new
  end

  def create
    @schedule = Schedule.new(schedule_params)
    if @schedule.save
      redirect_to schedules_path, notice: "予定を作成しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    schedule = Schedule.find(params[:id])
    schedule.update(deleted_at: Time.current)
    redirect_to schedules_path, notice: "予定を削除しました"
  end
  

  private
  def schedule_params
    params.require(:schedule).permit(
      :title,
      :memo,
      :start_date, 
      :finish_date, 
      :all_day)
  end
end