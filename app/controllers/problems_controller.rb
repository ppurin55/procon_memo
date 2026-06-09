class ProblemsController < ApplicationController
  def index
    @problems = Problem.search(params[:search])
    @total = Problem.count(:id)
    @difficulty_counts = Problem.group(:difficulty).count(:id)
  end

  def show
    @problem = Problem.find(params[:id])
  end

  def new
    @problem = Problem.new
  end

  def create
    @problem = Problem.new(problem_params)
    if @problem.save
      redirect_to @problem
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @problem = Problem.find(params[:id])
  end

  def update
    @problem = Problem.find(params[:id])
    if @problem.update(problem_params)
      redirect_to @problem
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @problem = Problem.find(params[:id])
    @problem.destroy
    redirect_to problems_path
  end

  private

  def problem_params
    params.require(:problem).permit(:title,:difficulty,:algorithm,:memo,:solved_at)
  end
end
