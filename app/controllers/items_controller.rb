class ItemsController < ApplicationController

  def index
    todo = current_user.todos.find_by(id: params[:todo_id])
    return render_not_found unless todo

    render json: todo.items, status: :ok
  end

  def show
    todo = current_user.todos.find_by(id: params[:todo_id])
    return render_not_found unless todo

    item = todo.items.find_by(id: params[:id])
    return render_not_found unless item

    render json: item, status: :ok
  end

  def create
    todo = current_user.todos.find_by(id: params[:todo_id])
    return render_not_found unless todo

    item = todo.items.build(item_params)

    if item.save
      render json: item, status: :created
    else
      render json: { errors: item.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    todo = current_user.todos.find_by(id: params[:todo_id])
    return render_not_found unless todo

    item = todo.items.find_by(id: params[:id])
    return render_not_found unless item

    if item.update(item_params)
      render json: item, status: :ok
    else
      render json: { errors: item.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    todo = current_user.todos.find_by(id: params[:todo_id])
    return render_not_found unless todo

    item = todo.items.find_by(id: params[:id])
    return render_not_found unless item

    item.destroy
    head :no_content
  end

  private

  def item_params
    params.permit(:name, :done)
  end

  def render_not_found
    render json: { error: "Not Found" }, status: :not_found
  end
end
